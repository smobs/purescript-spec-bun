module Test.Spec.Bun (bunSpec) where

import Prelude

import Control.Promise (Promise, fromAff)
import Data.Either (Either(..))
import Data.Foldable (traverse_)
import Data.Identity (Identity(..))
import Data.Maybe (Maybe(..))
import Effect (Effect)
import Effect.Aff (Aff)
import Test.Spec (Spec, collect)
import Test.Spec.Tree (Item(..), Tree(..))

foreign import bunDescribe :: String -> Effect Unit -> Effect Unit
foreign import bunTest :: String -> Effect (Promise Unit) -> Effect Unit
foreign import bunTestOnly :: String -> Effect (Promise Unit) -> Effect Unit
foreign import bunSkip :: String -> Effect Unit
foreign import bunAfterAll :: Effect (Promise Unit) -> Effect Unit

bunSpec :: Spec Unit -> Effect Unit
bunSpec spec = do
  let Identity trees = collect spec
  traverse_ registerTree trees

registerTree :: Tree String (Unit -> Aff Unit) (Item Aff Unit) -> Effect Unit
registerTree = case _ of
  Node (Left name) children ->
    bunDescribe name (traverse_ registerTree children)
  Node (Right cleanup) children ->
    bunDescribe "" do
      traverse_ registerTree children
      bunAfterAll (fromAff (cleanup unit))
  Leaf name Nothing ->
    bunSkip name
  Leaf name (Just (Item { example, isFocused })) ->
    let register = if isFocused then bunTestOnly else bunTest
    in register name (fromAff (example (\a -> a unit)))
