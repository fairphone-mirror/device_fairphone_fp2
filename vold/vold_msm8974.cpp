/*
 * Copyright (c) 2019 Fairphone B.V.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

#include "vendor_post_fs_data_init.h"

#include "init_gles_version.h"
#include "vold_msm8974.h"


static void init_gles_properties()
{
    /* We only end up here if the device is encrypted. Therefore, we can be sure
     * that the following call was not yet made by the related init hook. */
    init_gles_version();
}

void vendor_post_fs_data_load_properties()
{
    init_gles_properties();
}
