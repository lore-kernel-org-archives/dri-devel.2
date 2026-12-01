Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8698606A32A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=CrfzepRm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B9AC10E26C;
	Tue,  1 Dec 2026 10:39:33 +0000 (UTC)
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
 by gabe.freedesktop.org (Postfix) with ESMTP id 645C410F793
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 10:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-ID:MIME-Version:Content-Transfer-Encoding; bh=7l6QGy9Wts
 cwhAtUjvzH4PRQWitNJpLhTlQ9cB0rEW0=; b=CrfzepRmOaJdnjJpn3sL9CpMv5
 kkFGg2S3U43glkb2AU6XEnkA2SLfCOJaf3L9F0KqNhQe0zm+InvejNuIWN7kWuWR
 uq6tQgWSOc0eQ6iMbAZIwEe0pS/zOiqgo567MIk69ygBGcZB3M/eTEpZk8cI1yim
 zigvoLbYW7QcZkSAA=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.184.233])
 by mailimap2024 (Coremail) with SMTP id 3pYKCgCXDjPTow5rscMWAQ--.1143S2;
 Tue, 01 Dec 2026 18:39:16 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/4] drm/panel: novatek-nt36536: mode additions and
 lifecycle fixes for CSOT PP8807HB1-1
Date: Tue,  1 Dec 2026 18:39:11 +0800
Message-ID: <20261201103915.3503057-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: 3pYKCgCXDjPTow5rscMWAQ--.1143S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Cr43GF4xAF4xXr4xuF4kWFg_yoW8Zw45pF
 ZaqrWayrWkJ3yjyan7Aws2gFyfAan2yay3JFn0ka4UZ3WUuFy5AFZ3J34UZFy5Grs7Z3WY
 vFs8Ja4kGa4DAa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUkqb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
 A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
 jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
 8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
 64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
 Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_Jw0_GFyl
 42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJV
 WUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAK
 I48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r
 4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY
 6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7IU8IJPtUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sOByIAjwAvsw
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CSOT PP8807HB1-1 panel on the Lenovo Legion Y700 Gen4 (SM8750P) is
already supported upstream, but the driver only exposes the 120/60/30Hz
modes and its prepare/enable lifecycle loses state on failure. This
series adds the 40Hz and 24Hz modes and fixes three lifecycle bugs.

Patch 1 adds the two refresh rates. Patch 2 resolves the backlight and
configures every DSI device before the bridges are attached, because
attach can prepare the panel immediately. Patch 3 undoes the power-up on
every prepare() failure path instead of only the initialisation-sequence
one. Patch 4 stops the enable chain from marking a panel enabled after a
failed prepare.

Changes in v2:
 - patches 2-4: add Fixes: and Cc: stable, the ordering and error
   handling bugs are in the driver since it was merged in v7.3
 - patch 4: explain in the commit message why the guard is not moved
   into drm_panel_enable(); that function is void, and "prepare never
   called" is indistinguishable from "prepare failed" there, so
   panels whose bridge ops do not call drm_panel_prepare() would be
   skipped as well
 - no code changes since v1; the patches are identical apart from the
   commit messages

The 40Hz and 24Hz modes were measured on the panel. The lifecycle fixes
are build-tested and boot-tested on the Lenovo Y700 Gen4 only, not on
other boards using this panel.

*** AI-assistance disclosure ***
This series was prepared with the help of an LLM coding assistant. The
author reviewed every line, checked each claim against the source tree,
and ran the gates quoted above; the design decisions and any errors are
the author's.



Qianhui Xu (4):
  drm/panel: novatek-nt36536: add 40Hz and 24Hz modes for CSOT
    PP8807HB1-1
  drm/panel: novatek-nt36536: finish setup before attaching DSI devices
  drm/panel: novatek-nt36536: power off on any prepare failure
  drm/panel: novatek-nt36536: reject enable when prepare failed

 drivers/gpu/drm/panel/panel-novatek-nt36536.c | 74 +++++++++++++++----
 1 file changed, 58 insertions(+), 16 deletions(-)

-- 
2.53.0

