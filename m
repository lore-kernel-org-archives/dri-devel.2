Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1AB8606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:05:08 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41992112D73;
	Thu, 17 Dec 2026 08:05:08 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B1EC10E0A9
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:46:55 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso123176f8f.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:46:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797436013; x=1798040813;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3kpmRdCyNWXoR2A6Pix84bi2KzhlhIIvxYTtnD1WOsw=;
 b=YcmrlpvySu2a/PsHq1R4fAgdXxJIBIdhH/QTnxxYwgC7UE2aqdaddemZO0AhJYXnqc
 M0gH+e0ivi6DaMkutN8wb/Vo1BHVFvmae83ahOInVyoP2uw0nN+02p1D04YLSTuT9n3d
 jzr9eZIKm5y+vMjjIfeaatEwOyM45doAs56bZTzJSgf7/CgjP81ncR0dbNM1CFnOo2El
 HfQDuSo9VW9bHuUgFf6JKd/vblaj8NGHjJJuIctJpmQs3XjdpUxCxoFBnROyfoe9xMIZ
 PiwbOX9ujn6Lv438GdRCAMIllJwM8T7fs1Com7sqjqa6SxVWKhC9RdQoPlv3FYZ17AS5
 eaBg==
X-Forwarded-Encrypted: i=1;
 AL+hErH95AplG1oI/nyT6y/1/9vSnUiC/dU3ebeFRG2YaSvjVmNj3ZAQQpJqozeBSKKamWuucV3psOJlNDY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE/bGurIP+PR/WuxQpTgNY3DtLPRSC36dupgY/21XfTZT1zERPg
 7xh2GbGhYbxTU32N8oayLFSCmt44UTw9/aJNNQnGThw6dV/6/euayBqQ
X-Gm-Gg: AZFdTZePIv3yC90ghObGSHIecGb4ydAIuLn1Z3T8oGFq42xPbqOFmDpceWypWjgXwFd
 +Ov5iU1SNaTzZDzvZtk2bOV9FKu38GTbki9qucRhePuYDbIeUEX6Pp1AfryB8AoYlzfOk6eRIb1
 PDpTFk2szibEKuqWnBLHrVuN0yby9pLOIHLIzymjnz/ubRE/qfkQV0U6MHbTvZLXyl381kAoGnE
 UNCMkSzCqVGQggUZTG3YyELTOVR0n2YLOzL3bccuv0cIMdIRktfiT0BQqJ6XfYOE7/cf7obar4j
 zZCqeQVFWcVwOZPSU4rLESHf2iEQTv/8fHkSifFgjBrltksK7RTVCLvC2yx1XHqJt0o/NBXdee6
 5wEF5E61a29tQYRiy2ScDC4yEp1kGiGw5YffK6W+VUY3GSXh4nmLFN5R/tSJNtO98VngjZDhk54
 8M66Tw5ekcTXDN3vTSyUH8Bh+xiRFaJ+eWA7PBIfdLfGW7eKJBozUompbiPpVcO6O0SI01cJ6tl
 KbvMsqIVL2tsO1feaOC4dcjUoSkEyG6Bzw45ZojLGyQ35jJJHSL9r2CXAerLuwy03zfNfiqFvjb
 hzP7Gnxc3eztinYidvMC1Bvr3il6UgktXJqgc+Rr7znCL/PTvfgoHYRpxzIfJ8igCaC7vpnWiVN
 Fxz0NRz8r4KsMfeWKF15GRq1LDqqYawCtZUF09Xct/2hDZA==
X-Received: by 2002:a05:6000:2709:b0:4a7:a8f:5297 with SMTP id
 ffacd0b85a97d-4eb8483ec17mr766742f8f.19.1797436013376; 
 Wed, 16 Dec 2026 07:46:53 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c76csm6251570f8f.28.2026.12.16.07.46.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:46:52 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Lee Jones <lee@kernel.org>,
 Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu <jian.hu@amlogic.com>,
 Jianxin Pan <jianxin.pan@amlogic.com>,
 Ronald Claveau <linux-kernel-dev@aliel.fr>,
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 mfd@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-pm@vger.kernel.org
Subject: Re: [RFC PATCH 00/22] Amlogic T7: display (VPU and HDMI TX) and Mali
 GPU
Date: Wed, 16 Dec 2026 15:46:50 +0000
Message-ID: <20261216154650.1406363-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
References: <20261213100421.907799-1-tanure@linux.com>
 <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neil,

On 12/14/26 09:51, Neil Armstrong wrote:
> It would be better to reuse the current drm/meson by making it more
> modular, try to move the current GX/G12 code into callbacks and implement
> the T7 with this.

OK, I will do that. I compared the registers: of the 81 VPU registers in
the T7 driver that meson_registers.h also defines, 79 have the same
address as on G12A. Only the two OSD scaler control registers moved. So
most of the T7 VPU code is already in drm/meson, and the T7 part becomes
small: the encoder routing through the secure monitor, the per-OSD
colour matrix, the OSD blend and scaler setup, and the video clocks
through CCF.

My plan:
1. A refactor with no functional change: a per-SoC ops structure in the
   match data replaces the meson_vpu_is_compatible() checks in the
   plane, CRTC, VIU, VPP and HDMI encoder code. I can test G12 on a VIM3
   (G12B). I have no GX board, so I would need help to test GXBB, GXL
   and GXM.
2. T7 VPU support as one more set of callbacks.

I would base this on Ronald's CCF series, because it also changes
meson_drv.c, meson_vclk.c and the VPU binding. Is that fine with you, or
should I wait until it is merged?

> Separate nodes, as today for GX/G12.

OK. The T7 HDMI transmitter becomes its own node and a drm_bridge driver
(DRM_BRIDGE_OP_HDMI), linked to VPU port 1 and to an hdmi-connector
node. The HDMI PLL and video clock setup stays on the VPU side, as
meson_encoder_hdmi does today.

Other changes for the next version:
- The T7 HDMI TX PHY has its own register block in the analog control
  area, accessed by MMIO, so I would keep it as a separate PHY driver.
  If you and Martin prefer it inside phy-meson-hdmi-tx.c once Ronald's
  series lands, I can move it there.
- The clock patches (HDMI PLL fix, video, VPU and HDMI TX clocks) go to
  their own series. My vid-pll-div patch does the same as Ronald's
  03/18, so I drop it and use his.
- The cursor plane comes later, as a separate patch.

Thanks,
Lucas
