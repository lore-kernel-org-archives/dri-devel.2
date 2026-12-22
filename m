Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70249606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 06:57:50 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD3DA10E372;
	Tue, 22 Dec 2026 06:57:49 +0000 (UTC)
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 30D9A897E0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:57:46 +0000 (UTC)
X-UUID: fa3418a2fdd411f19a56ed5b684f684d-20261222
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19, REQID:7efdca60-e33c-416b-926e-3ee1acb967ac, IP:0,
 U
 RL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
 :release,TS:25
X-CID-META: VersionHash:7db8b62, CLOUDID:246d4d0dbf39dbc225c859700a5c3baf,
 BulkI
 D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:5,IP
 :nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,
 LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: fa3418a2fdd411f19a56ed5b684f684d-20261222
X-User: yanglinlin@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
 (envelope-from <yanglinlin@kylinos.cn>)
 (Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
 with ESMTP id 1942485870; Tue, 22 Dec 2026 14:57:39 +0800
From: Linlin Yang <yanglinlin@kylinos.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>,
 David Airlie <airlied@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>,
 Jerry Han <hanxu5@huaqin.corp-partner.google.com>,
 Douglas Anderson <dianders@chromium.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Linlin Yang <yanglinlin@kylinos.cn>
Subject: [PATCH 0/4] drm/panel: Use mipi_dsi_*_multi() in four panel drivers
Date: Tue, 22 Dec 2026 14:57:17 +0800
Message-Id: <20261222065721.401338-1-yanglinlin@kylinos.cn>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series converts four panel drivers to the MIPI DSI multi-context
helpers, as suggested in Documentation/gpu/todo.rst.

The deprecated calls converted per driver:

  innolux-p079zca      4 (set_display_off, enter/exit_sleep_mode,
                          set_display_on)
  boe-himax8279d      7 (write_buffer init table, set_display_off,
                          enter/exit_sleep_mode, set_display_on)
  khadas-ts050        10 (dcs_write init commands, exit_sleep_mode,
                          set_tear_on, set_display_on)
  samsung-s6e63j0x03   9 (write_buffer wrapper, set_display_off,
                          enter/exit_sleep_mode, set_column_address,
                          set_page_address, set_display_brightness,
                          set_tear_on, set_display_on)

Each patch preserves the command sequences and transaction
boundaries of the original code. The error handling follows the
accum_err model: the first failed command stops subsequent
transfers and its error is propagated through the existing cleanup
paths, instead of checking each return value separately. Where the
original code attempted a second command after the first one
failed, accum_err is cleared between the commands to preserve that
behavior.

The innolux-p079zca unprepare() path now always completes its
power-off sequence instead of returning early when ENTER_SLEEP_MODE
fails; the per-patch commit messages describe this in detail.

The _multi helpers log command failures, so the per-call dev_err()
messages are dropped.

None of the four panels has been tested on hardware.

Build tested with W=1 on arm64; checkpatch reports no errors or
warnings for all patches.

Linlin Yang (4):
  drm/panel: innolux-p079zca: Use mipi_dsi_*_multi() functions
  drm/panel: boe-himax8279d: Use mipi_dsi_*_multi() functions
  drm/panel: khadas-ts050: Use mipi_dsi_*_multi() functions
  drm/panel: samsung-s6e63j0x03: Use mipi_dsi_*_multi() functions

 drivers/gpu/drm/panel/panel-boe-himax8279d.c  |  80 +++----
 drivers/gpu/drm/panel/panel-innolux-p079zca.c |  36 ++--
 drivers/gpu/drm/panel/panel-khadas-ts050.c    |  65 +++---
 .../gpu/drm/panel/panel-samsung-s6e63j0x03.c  | 198 +++++++-----------
 4 files changed, 144 insertions(+), 235 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.25.1

