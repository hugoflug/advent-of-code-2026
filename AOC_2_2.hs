import Data.List (elemIndex, sortOn)
import Data.Maybe (fromJust)

main :: IO ()
main = do
    file <- readFile "AOC_2.txt"
    print . solve $ file

solve :: String -> Int
solve = let distance a b = if a == b then 6 else (ix b - ix a) `mod` 6
            ix = fromJust . flip elemIndex "roygbv"
            rearrange curr list = case list of
                [] -> []
                l -> let sorted = reverse . sortOn (distance curr) $ l
                     in (head sorted):(rearrange (head sorted) (tail sorted))
    in snd . foldl (\(last, sum) x -> (x, sum + distance last x)) ('r', 0) . rearrange 'r' 
