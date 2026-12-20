// SPDX-License-Identifier: AGPL-3.0-or-later

/**    ----------------------------------------------------------------
 *     webpack.config.cjs
 *     ----------------------------------------------------------------
 *     Copyright ©
 *       Pellegrino Prevete
 *         2024, 2025, 2026
 * 
 *     All rights reserved
 *     ----------------------------------------------------------------
 * 
 *     This program is free software: you can redistribute it and/or
 *     modify it under the terms of the GNU General Public License as
 *     published by the Free Software Foundation, either version 3 of
 *     the License, or (at your option) any later version.
 * 
 *     This program is distributed in the hope that it will be useful,
 *     but WITHOUT ANY WARRANTY; without even the implied warranty of
 *     MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 *     GNU General Public License for more details.
 * 
 *     You should have received a copy of the
 *     GNU General Public License along with this program.
 *     If not, see <https://www.gnu.org/licenses/>.
 */

const
  _path =
    require(
      'path');
const
  _output_dir =
    _path.resolve(
      __dirname);
const
  _project =
    "crash-js";
const
  _input_file_name =
    _project;
const
  _output_file_name =
    `${_input_file_name}.js`;
const
  _input_file_path =
    `./${_input_file_name}/${_input_file_name}`;
const
  _node_fs_ignore =
  { resourceRegExp:
      /^node:fs$/ };
const
  _yargs_ignore =
  { resourceRegExp:
      /^yargs$/ };
const
  _yargs_helpers_ignore = {
    resourceRegExp:
      /^yargs\/helpers$/
  };
const
  _webpack =
    require(
     "webpack");
const
  _limit_chunk_count_plugin =
    _webpack.optimize.LimitChunkCountPlugin; 
const
  _limit_chunk_count_plugin_kwargs = {
    "maxChunks":
      1
  };
const
  _limit_chunk_count_plugin_instance =
    new _limit_chunk_count_plugin(
      _limit_chunk_count_plugin_kwargs);
const
  _ignore_plugin =
    _webpack.IgnorePlugin; 
const
  _node_fs_ignore_plugin =
    new _ignore_plugin(
          _node_fs_ignore);
const
  _yargs_ignore_plugin =
    new _ignore_plugin(
          _yargs_ignore);
const
  _yargs_helpers_ignore_plugin =
    new _ignore_plugin(
          _yargs_helpers_ignore);
const
  _output = {
    path:
      _output_dir,
    filename:
      _output_file_name
  };
module.exports = {
  entry:
    _input_file_path,
  output:
    _output,
  optimization: {
    moduleIds: 'deterministic',
  },
  resolve: {
    alias: {
      _project:
        _path.resolve(
          __dirname,
          `${_project}/${_project}`),
      "path":
        _path.resolve(
          __dirname,
          'node_modules/path/mod.js'),
      "web-worker":
        _path.resolve(
          __dirname,
          'node_modules/web-worker/dist/browser/index.cjs'),
    },
    fallback: {
      "node:fs":
        false,
      "utils":
        false
    },
  },
  externals:
    { yargs:
        'yargs' },
  plugins: [
    _limit_chunk_count_plugin_instance,
    _node_fs_ignore_plugin,
    _yargs_ignore_plugin,
    _yargs_helpers_ignore_plugin
  ]
};
