require_relative '../lib/merge_sort'

describe Recursive do 
  describe '#merge_sort' do 
  [
    {array: [], sorted_array: []},
    {array: [73], sorted_array: [73]},
    {array: [1, 2, 3, 4, 5], sorted_array: [1, 2, 3, 4, 5]},
    {array: [3, 2, 1, 13, 8, 5, 0, 1], sorted_array: [0, 1, 1, 2, 3, 5, 8, 13]},
    {array: [105, 79, 100, 110], sorted_array: [79, 100, 105, 110]},
  ].each do |hash|
      it do 
        result = Recursive.merge_sort(hash[:array])
        expect(result).to eq(hash[:sorted_array])
      end
    end 
  end
end