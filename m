Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35671606A321
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6KETYaG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF77A1123AF;
	Tue, 15 Dec 2026 23:11:51 +0000 (UTC)
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com
 [209.85.208.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 166A110E132
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 23:11:26 +0000 (UTC)
Received: by mail-lj1-f174.google.com with SMTP id
 38308e7fff4ca-3b04277e6f6so13020681fa.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797376284; x=1797981084; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PL4m4Is6axcFyg4lnIywXFtP679EjUWtzmFkfX5YpaA=;
 b=M6KETYaGpuU6Cc/lrDD9JrYKOKmcILIBzNzZQr3yyhnuqo+Ok4xpTgyaZrw1eS2A2I
 lS1g+njZ79jxdiPsHHzQHAxiWbAsl9p+9qyImHCUfDql5tySmlazzon7CWkwX+fWRnUt
 4yauun5I8iz788LvBhm0bA/2BqYnNfZ0Kalokv5Ho/QABiXeftSaWiFYChwMyoi8ugk0
 eyICNhwhcZRuImiNdHihPN3QwuRoE4innEgRtCth+dncel2vFIcuumyC7lh0OKFeObB6
 z/a1OuWAntgpz3bH3eNOcSRVdABsX6Y0eRU/t0CDSkfKoaW63fUS0wJY7HWkl+Z4NOaN
 g6UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797376284; x=1797981084;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PL4m4Is6axcFyg4lnIywXFtP679EjUWtzmFkfX5YpaA=;
 b=zL1W+xaPeNiATHHM/1R660g9muwYpruR+4wdiPtkwBe/mgT4mt1po58Zs7V3Jc0YCa
 Z12XvLkfxJpYkswVq3ip+8qjYWTIt6bkspJzSPPCqtJcynEEJ0Ah/+2BPyCYI12YGakT
 aELCD1+EkDRsXqOhT+Ab1YGXo+f58WfZ1dBN3/9uFoj2r/hTbLCE1wYTN4o10uF24995
 JpUbdp29Lt1/wP4yR1Y0PyMsm+Wgit4xiQufKsTXI20NZI5LD9ngTPDHEsBMjXTi2a8g
 dEkzozRDDkY/W2+TQK85iXHzwmKdxHpQ0KffqgeSjrjNjOceWko0kIS9bZRgBIz6epIR
 fFUw==
X-Forwarded-Encrypted: i=1;
 AL+hErFXFRgxj9ifZwvCmvX1wClJt9LSfmOYws9c9i4yCzoZ0OLcVAJx0VUvGHO3XlTPg6yJqYJYicnJOnY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFavYAou5rSyiDg3L9lxqwhFFPfSmS5lhKV2KO5jdbyJ4lF+4L0
 WSG05FSj4Ia3uZAPjoD4q0hR8VpU4abGj6Wu511o9uheYgD/ASMuNfRO
X-Gm-Gg: AZFdTZewyJ32n3He924iycR77vzEIZdNjyUbgW4pdi3zeU8UKAj3ggMaiaawrxb6SF5
 EBqxU+IQlDI0tNoaEn9x0FEOhPsvNazPf4E3uc/JrUr0Wr9v0lpPYIR9jY48KFyPQFxSxInTx3A
 rLyVIZZEsl6CHO+s4DHFqZOrWe+AGVoxrL6ututDK4yjUm8Ct9OvUTUL4bncC0sJmBCnjONf4ix
 2csfRRVqG9x7vQ5ECqWiJy/VpfXPTJYml51w9iuZ4nYWTz7/OcveIWkCJac0XBv7QUT3n2ty9S0
 cTK16vv08ZcMR4yZpOZP7b4c9ogfNFERMEbCAvWCfUoww2HEpUmutSsgk60y31RwN27n0ezofWJ
 3hkq6LdcKf1GudWpdAC6kwTup0W2riDycJlhr78XC8bYvJIKYfAxfNkCBjI9Ijyh2dG1tdWvUuo
 xNv8O/TYiRTkGdWRTxkV4R4h14TinYIh4P3OAMSA9exaCw+2sMqfq4wdEHCE7eKo5iQUf8ittEw
 DioF/L7sOd5EaC/WCtVL2nsZg5Ot6B8zC97eUAuaighcedsK1NRHLaJJgHEKTDT/FlqfkxGJCn1
 r5Vrs0hbA62+1BVplFDt+sore7L93fEbtmxgVM8l2B4Ca/qIPi+xBD+Yo2JlhnfTI+nisxN1hKS
 pVFZqpp+MhCS+igLdXW3OAanhDTFRuE3oaYLWuIM0xybJpXXC2jnZ6EfYc2ImZELG1WWJsL179v
 QnQwvBHZk1N9Uz5+0VN2h8OLS0J8364pl6t3F8KSreLvvEdrUQ09WIyJFzHMDK/A1I7QBzeBJvf
 hI=
X-Received: by 2002:a05:651c:1991:b0:3b0:1b49:ae07 with SMTP id
 38308e7fff4ca-3ba09845a38mr672761fa.28.1797376283566; 
 Tue, 15 Dec 2026 15:11:23 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b9dee80fc3sm1746431fa.30.2026.12.15.15.11.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 15:11:23 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: David Heidelberg <david@ixit.cz>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, phone-devel@vger.kernel.org
Subject: [PATCH v2 0/2] drm/panel: novatek-nt36672a: Add Tianma TL062FVMC32-01
Date: Wed, 16 Dec 2026 01:10:16 +0200
Message-ID: <20261215231018.168707-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Tianma TL062FVMC32-01, the panel of the Lenovo S5 Pro (SDM636),
to the nt36672a driver. Init and power-off sequences and timings come
from the vendor device tree.

Tested on the phone with the driver from this base built as a module for
a 7.3 kernel: the picture is right, and screen off/on cycles work with
no DSI errors.

On msm the panel needs Alexey's prepare_prev_first patch [1], like the
other panels of this driver. The series builds without it.

Changes in v2:
- Patch 2: add page switch helpers like the ones in
  panel-novatek-nt36672e.c and name the pages used by the new sequence
  (David).
- Patch 2: add a comment that the vendor sequence turns the display on
  before exit sleep.
- The commands sent to the panel are the same as in v1 (I compared the
  command streams), so the test above still applies and I kept Alexey's
  Reviewed-by.
- Link to v1: https://lore.kernel.org/all/20261214143351.94173-1-gabin278@gmail.com/

[1] https://lore.kernel.org/all/20261214-nt36672a-prepare-prev-first-v1-1-4d9a19fa9608@minlexx.ru/

Andrey Derkach (2):
  dt-bindings: display: novatek,nt36672a: Add Tianma TL062FVMC32-01
  drm/panel: novatek-nt36672a: Add Tianma panel for Lenovo S5 Pro

 .../display/panel/novatek,nt36672a.yaml       |   1 +
 .../gpu/drm/panel/panel-novatek-nt36672a.c    | 171 ++++++++++++++++++
 2 files changed, 172 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.53.0

