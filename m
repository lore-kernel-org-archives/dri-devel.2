Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307D8606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 07:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=VcNXDOHP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94FDD10E13D;
	Sat, 19 Dec 2026 07:34:17 +0000 (UTC)
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.154.155.102])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B72F10E13D
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 07:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
 s=altu2504; t=1797665611;
 bh=WhN7siZwibFeHpF2j4c+lN+FSvS2c5VvkPauekrAJcg=;
 h=From:Subject:Date:Message-Id:MIME-Version:To;
 b=VcNXDOHPXInnmrlJaaChTToPmPx0zn8pRLJnCy4uZ6ZcDI+S9MU4oXEogQhRYDYMZ
 KP32KQnJ4/qc1XM2xFUN6sUeZqK+vrN1bx50h3FNpJaxJyNllHnrLCy80TiCtffQuL
 IhUAMPfpm8wFDnTWGCc6fygTHKmSmjpRlXTi5kAI=
X-QQ-mid: esmtpgz14t1797665609t6c0f0dee
X-QQ-Originating-IP: kdUO7vrEnnSE7PQcE7msGVtx9YGRIRAzB8Zn2EH2Qmo=
Received: from [127.0.1.1] ( [61.154.14.86]) by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 15:33:25 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8076764135765386460
From: Chaoyi Chen <kernel@airkyi.com>
Subject: [PATCH v2 0/3] drm/rockchip: vop2: Check dclk rate in
 vop2_crtc_atomic_check()
Date: Sat, 19 Dec 2026 15:33:18 +0800
Message-Id: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBBFf4XM2hpaBYIr/sOwkOnUjg/atNhoC
 P9uwbWbSU7uvWdmiBSYIpyKGQIljuzGDGpXANrLeCXBOjOoUtVSyUok55VAS3gXGh/5mGNlhqH
 BsiXIKx/I8Hsznvsfx9dwI5xWzdqwHCcXPtvLJNfef3uSQgo0NbaNlgfdqi64nKFlH/fontAvy
 /IFQ2NbgMUAAAA=
X-Change-ID: 20261215-vop2-check-dclk-df45fbb7c09e
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Alexey Charkov <alchark@flipper.net>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Chaoyi Chen <chaoyi.chen@rock-chips.com>
X-Mailer: b4 0.16.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: Of7gKfsrYI5Af9XFP8TUhZUVgYA5PvULWIVLPqrNL+JFklnU64Ng+yVV
 lonE3fbe/e1K9HMpJzj5sVO5klZNgZLiDuKD8NjZezWUisEh2XxgUZw4UhF0n8+LxFqFdMN
 gD/WJzrouNhsaejScIS65q5oa3Ifd7066wUxV2P0qqhLlBW85903pgEgiOHoxqTJUQMnGgR
 I8Oyg5IQUWLpT5j9b5fNdndrRrCR0PSKeGhcC0G2LmCJ3iyf/M+JwbG5ZgS00VZ9aX8ZTi6
 nBG09Q0ddo09btRsWTiPv9kFwlOaFZdV0iOJa9+8mfZkx4r6/Gj9xQZJGTntDStFyzbzigE
 aXyUPNG3Aq2FjOlM+cUmMhDLTqygH9heqW3Qv8gbmeKkLZMinsojyAbQ1kzU07f1pu6Ph75
 oXNRoy4+v2UwdTlX7P56XfD6Y7KaRQPqrGSK/TWWB/zetIUBBz+zLoGmZCf5GjqvaM4Tno2
 JVGSIapnt+2wDHwnAzjoNxb5PoxJMLAPbLxvbrKtM26haIbQVM2Rnv9/ahMyxaoPq/AC6WS
 pjbMajP0Iw2Ho8To66qfRoCd8PyEBWuP5IMNTcbfuXxQZTCcsxUKN8vg76sTXfKiYyprqo7
 H14IedD33n2GZB5vnhRhlDBuPR068xzJu5hxUZjM+/0RZucsobtzmO2g6DfyoJWP9pv8ncs
 frh2dgqPdQC7ojcDsfZR+yINIExcI/57d+zVlhltssydb6exojBu4LewgxOFiVJVJWP5xtg
 jODJe7iFLw4PoOl9LVGEJNmV5Dxfq6A5LlqX8deFHG3+xpNMOM8j3wlEETH8A+oSDieAY/D
 95DBXpdq7cc3nR/EIdw3INCwZzVnCEh3DHvVoS05++EwpgqgqNTNHs/4l50kd4/yNB9wb+c
 ptHnVGUtfz2kCF5mb+nwM1pYixScDNaXUqHjAY3ohBzCliShBq2Fk8AqSVjAxxlsbYAKEsP
 Lebo7gmwG1HPzUoCCZDsTbm6QqjJFy4Xz8QM5kKUzwqs6deN40MMBYzIlns706eHn807AMp
 OOVbtOOZIq2Kk+O2YqcpCwIA5sl7cy5w80R7kz9OeV4m1eXV/U
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HDMI and DP generally require an accurate pixel clock, otherwise it
may cause display glitches.

Let's check it in vop2_crtc_atomic_check().

Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
Changes in v2:
- Relax the frequency tolerance to 0.5%(Alexey).
- Try to get real frequency of dclk(sashiko).
- Use drm_dbg() instead of drm_warn()(sashiko).
- Link to v1: https://patch.msgid.link/20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com

---
Chaoyi Chen (3):
      drm/rockchip: vop2: Add get_dclk_rate callback
      drm/rockchip: vop2: Extract HDMI PHY PLL parent selection helper
      drm/rockchip: vop2: Check dclk rate in vop2_crtc_atomic_check()

 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 103 ++++++++++++++++++++++-----
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.h |   2 +
 drivers/gpu/drm/rockchip/rockchip_vop2_reg.c |  44 ++++++++++--
 3 files changed, 128 insertions(+), 21 deletions(-)
---
base-commit: a9083f011185065cf8a5118ee16750175cf130a3
change-id: 20261215-vop2-check-dclk-df45fbb7c09e

Best regards,
--  
Chaoyi Chen <chaoyi.chen@rock-chips.com>

