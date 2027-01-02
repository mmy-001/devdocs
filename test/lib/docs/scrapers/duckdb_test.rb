require_relative '../../../test_helper'
require_relative '../../../../lib/docs'

class DuckdbScraperTest < Minitest::Test
  def test_prefixed_tag_reports_a_new_major_version
    scraper = Docs::Duckdb.new
    stub(scraper).get_github_tags { [{ 'name' => 'v2.0.1' }] }

    latest = scraper.get_latest_version({})
    assert_equal '2.0.1', latest
    assert_equal 'Outdated major version', scraper.outdated_state('1.1.3', latest)
  end

  def test_unprefixed_tag_keeps_the_major_version
    scraper = Docs::Duckdb.new
    stub(scraper).get_github_tags { [{ 'name' => '2.0.1' }] }

    assert_equal '2.0.1', scraper.get_latest_version({})
  end
end
