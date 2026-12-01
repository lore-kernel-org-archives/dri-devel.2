Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 825B6606A325
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=bS1YRSYs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFE0810E90E;
	Tue,  1 Dec 2026 09:15:32 +0000 (UTC)
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
 by gabe.freedesktop.org (Postfix) with ESMTP id D52B010E90E
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 09:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-ID:MIME-Version:Content-Transfer-Encoding; bh=bsXP2n2SxE
 X4FUhqbTdNt7Gu3fjwrcDquhhfYkBNc8A=; b=bS1YRSYsB/wV43U29GjgOG2IVy
 4lN9o6q1/hboFkBBpQreOSklsI5VZwnR9aogOl4EUYa4tgse8deIINwwWutANgmr
 7SnpgUnDhAoO6fkQTQoz47cVjyXE6DD64++jzNOoLINGMOl2MUyb8lhkLpAAgRL0
 7669idnooreaynnWs=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.184.233])
 by mailimap2024 (Coremail) with SMTP id 3pYKCgDXPyQOkA5rXmIWAQ--.949S2;
 Tue, 01 Dec 2026 17:14:55 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] drm/panel: novatek-nt36536: mode additions and lifecycle
 fixes for CSOT PP8807HB1-1
Date: Tue,  1 Dec 2026 17:14:50 +0800
Message-ID: <20261201091454.153619-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: 3pYKCgDXPyQOkA5rXmIWAQ--.949S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCr48XF13ZFWktw1rGF18Grg_yoW5Cr1xpF
 WFq39xAFWkG34IyanrZw4xXFyfAa1ftrW3tFnxGa4DA3W5ZF10yrW8J34UZas8Grs3A3Wa
 qF10v34kWayDAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUkqb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
 A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xII
 jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
 C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
 0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2z280aVAFwI0_Jr0_Gr
 1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I0En4kS14v26r1q6r43
 MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr
 0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0E
 wIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJV
 W8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAI
 cVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5fpnJUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sOByIAjwAls6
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

This series extends the in-tree novatek-nt36536 panel driver for the CSOT
PP8807HB1-1 panel used on the Lenovo TB322FC tablet (SM8750, dual DSI).

Patch 1 adds the 40Hz and 24Hz modes the panel supports in addition to the
six modes already listed; the totals are the datasheet values laid out the
same way as the existing entries.

Patches 2-4 are lifecycle fixes found while bringing the panel up:

  - Attaching a DSI device can bind the DRM bridge and prepare the panel
    right away, so both the backlight device and the DSI format/mode flags
    of the secondary link have to be in place before the first attach.
    Patch 2 resolves the backlight first and configures all DSI devices in
    a separate loop.
  - Patch 3 gives prepare() a single power_off exit, so a failure after
    the init sequence does not leave the panel powered with a
    half-programmed state, and checks dsi_ctx.accum_err after the batched
    MIPI writes, since those helpers only record their error there.
  - drm_panel_prepare() cannot report a failure to its caller, so the
    enable part of the bridge chain still runs when prepare failed.
    Patch 4 adds an enable() callback that refuses in that case instead
    of marking the panel enabled and lighting the backlight on an
    uninitialised panel.
    This is a pattern I have not seen in other panel drivers; the two
    alternatives I considered were dropping the panel from the chain on
    failure (not possible from prepare()) and letting the first unprepare()
    clean up (keeps a powered panel with a wrong state until then).  I am
    happy to rework patch 4 if the current shape is not wanted, the series
    works without it.

The series is compiled and style-checked against v7.4-rc5 (fe6ff8d5d675c).
There is no binding or DTS change.

Changes since the 2026-10-13 internal version of this series (not posted
before):
  - rebased from v7.3-rc7 onto v7.4-rc5; no source change was needed, the
    touched hunks are identical in both trees (only line offsets moved);
  - author/SoB spelling normalised to "Qianhui Xu" (same person, same
    address) to match the rest of my submissions; the patch bodies are
    otherwise unchanged;
  - the panel mode data, the prepare()/enable() ordering and the error
    handling are unchanged from that version, so the review questions
    listed there (scope of patch 3, new pattern in patch 4) still apply.

*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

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

