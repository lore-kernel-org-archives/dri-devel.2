Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B47E1606A32C
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kua50sBs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E51D112533;
	Wed,  2 Dec 2026 21:12:46 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E232311250F
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 21:12:39 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so126226945e9.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 13:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796245958; x=1796850758; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qKxfIyhAu0+IMHDRpXmpy88n1U79FIJeVxGpD1+ucO0=;
 b=kua50sBsMWxJZGknHiqhuHt8Ra4CL/Ypa5TzhtQtHqHn2Ila3N0vroPeniazWL71Ij
 Facy06YlfiXFVtRvHpWSrI4N43hdPxnzrNZppJ+i9K0cpkv0pC6a4Eam46nOUK0/vegU
 Mnw6XwqrH1fzEyvDomWu6smrEUypgdfmF4TqAPm49YkxAKXVMm8v57sgi+L6trjeElz1
 KYuudQaQmzfnaXE1bpPpCBxHZS7uPAICDreAazMMaLCyYe1LZbP9YrGcHlgcDdinqv2Q
 gyxlhZaSiYYKOjFs0BlQMQzS79LS/k2Lm/vz+XnXv3ZnCGpU54vCyXAD+lEG/uSFBR+R
 lgfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796245958; x=1796850758;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qKxfIyhAu0+IMHDRpXmpy88n1U79FIJeVxGpD1+ucO0=;
 b=K80G2sxPwk7WZbTRLXDRPK6VZJTbnNnEul0h+tXSpQwUHQB97qpG5/HzTp9IgukMtn
 BDc1+vDoBDqd888c95FkCMrfeVk7GCfuRJ/TlOQlpDyRNlI/Fm6/Po2LSfBz8GShF/Nu
 FLaO1wr+aIOkttIkjcx71gcFEHH0duu/2D6E3vAdcVop/R2kVmr1C9wHJLoWKoVuFkrW
 HsqvAx+E2WjEbSNIx5UpNzGc9elNBZXPML7n2Y8Z39IpLm5PcGw7JW9Gu8H7HQ3E02z4
 wJq33QzjGoCgNV0Fvc0hDNO2SfF/rbcZpGE5BmkNfYYWo4QGcoAXxlG83lRm7EqGNFXt
 i47Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFVcU57/ub1BRZBJL6Y1Yfeahds4oF3XOVs8UwDoG9NRy6dxlt6EojRnr7KnvAtweTUK07YN0MX3Q0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+LPa5egtcdUna4M50yyJyFiAO5wCpIHZbEdd3kUHCH9nt5T9p/
 swmNDe/qoSWe7piCJSqaLBFXs6wqPkiJYu3m90LDWAUJsNr/j4CB4bhF
X-Gm-Gg: AZFdTZfdDZcKGoM4/+xUCndK/nAa/UZcj6oMvWsigIUX1StsYZXWHCjV5CPzzVA9+1c
 aJSeanlXn+b14BDVQQ+2zNbTiJ+Ivf+vf4FGcLnB9a5xJKQ4jBhjDng11bcVg2lCeoS62bcE5Fb
 e1QimxSbD+gag9i0wyUo+nBVuP9HmQnPwmDl2N2FIhSPbYG5SesLE6pw7EOo4FJ0UFhSCOwXF+R
 NgnHrs50kaHjrAOGJAMgtPTh18V/C144xO+/G3dFDgcA7V+egataHXCH403w1TJ1snbXi6CjJ7i
 zueqScg8rmPoDu/qOMvBizFQSLO9teA4PH9nxoMr29+miF74An/SjELwJAEAg+NIONfLs8yQ/Bn
 O4+l5r2bIvLNaUn0K+ZlSwGzKEoh7Me+q98k7X9jHALlZ4ri5j5foXHIBl7XEphcNX0rJadpbWU
 uvq+BFJPBDFHThmx5Z6HZP6UxWSnMkChPUXdN6fE8QeqEVXULTVSmFwVG9VpLp21uk486bWJR2q
 xviOgOrkjKbPUtwuIiO36vUqMNAusZbkwCaUfDQWx0bnFzGzOP8oBImIOvYrs0ioA/fgz9nZQV3
 TtP103/UJuA8kxJWHsAGIiipIEedam38E2s3f3JGlpueGFZy8hgUFHpoMZFHxSMrprnFckUFBha
 DAVB4nuh4S4txfFLOEFNVRv8Ewg74eYXmhj+q3Z0VLjORBQRRg8rNDNpMDKis6UVo2wfrmzrdc4
 C4DIHphtYsz06+
X-Received: by 2002:a05:600c:638f:b0:4bb:7581:2bb9 with SMTP id
 5b1f17b1804b1-4bb8892692dmr760030235e9.22.1796245958211; 
 Wed, 02 Dec 2026 13:12:38 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net
 (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00704ebsm15576725e9.13.2026.12.02.13.12.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 13:12:37 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Pierre-Hugues Husson <phh@phh.me>,
 Icenowy Zheng <zhengxingda@iscas.ac.cn>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 sashiko-reviews@lists.linux.dev
Subject: [PATCH 3/3] drm/panel: ilitek-ili9881c: Add GPD XD panel
Date: Wed,  2 Dec 2026 22:12:33 +0100
Message-ID: <20261202211233.3024959-4-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202211233.3024959-1-romain.tisserand@gmail.com>
References: <20261202211233.3024959-1-romain.tisserand@gmail.com>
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the 5.0" 720x1280 panel of the GPD XD (RK3288 handheld), an ILI9881C
on 4 DSI lanes.

The initialization sequence and the timings are the ones of the stock
Android firmware (screen-on-cmds and display-timings in its device tree:
60 MHz, horizontal front porch/sync/back porch 10/13/4, vertical 48/4/8).
The final page 0, TE-on, sleep-out and display-on commands of the stock
sequence are left out: the driver sends them. Pierre-Hugues Husson first
used this sequence in "panel ili9881: Add panel for GPD XD", in the
rk3288-2023-09 branch of https://github.com/phhusson/linux
(https://github.com/phhusson/linux/commit/c918f1d0fd1f).

The panel does not display correctly in burst mode; it works in
non-burst mode with sync pulses, with commands sent in low-power mode.
On RK3288, non-burst mode also needs "drm/bridge: dw-mipi-dsi: let the
glue compute the hcomponent lbcc" (under review) for a stable picture.
The physical size is from the 5.0" 16:9 diagonal.

Co-developed-by: Pierre-Hugues Husson <phh@phh.me>
Signed-off-by: Pierre-Hugues Husson <phh@phh.me>
Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
---
 drivers/gpu/drm/panel/panel-ilitek-ili9881c.c | 216 ++++++++++++++++++
 1 file changed, 216 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
index acc560dc5ea5..d962df390815 100644
--- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
+++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
@@ -2387,6 +2387,195 @@ static const struct ili9881c_instr dt300249_init[] = {
 	ILI9881C_COMMAND_INSTR(0xd3, 0x3f),
 };
 
+static const struct ili9881c_instr gpd_xd_init[] = {
+	ILI9881C_SWITCH_PAGE_INSTR(3),
+	ILI9881C_COMMAND_INSTR(0x01, 0x00),
+	ILI9881C_COMMAND_INSTR(0x02, 0x00),
+	ILI9881C_COMMAND_INSTR(0x03, 0x53),
+	ILI9881C_COMMAND_INSTR(0x04, 0x13),
+	ILI9881C_COMMAND_INSTR(0x05, 0x13),
+	ILI9881C_COMMAND_INSTR(0x06, 0x06),
+	ILI9881C_COMMAND_INSTR(0x07, 0x00),
+	ILI9881C_COMMAND_INSTR(0x08, 0x04),
+	ILI9881C_COMMAND_INSTR(0x09, 0x04),
+	ILI9881C_COMMAND_INSTR(0x0a, 0x03),
+	ILI9881C_COMMAND_INSTR(0x0b, 0x03),
+	ILI9881C_COMMAND_INSTR(0x0c, 0x00),
+	ILI9881C_COMMAND_INSTR(0x0d, 0x00),
+	ILI9881C_COMMAND_INSTR(0x0e, 0x00),
+	ILI9881C_COMMAND_INSTR(0x0f, 0x04),
+	ILI9881C_COMMAND_INSTR(0x10, 0x04),
+	ILI9881C_COMMAND_INSTR(0x11, 0x00),
+	ILI9881C_COMMAND_INSTR(0x12, 0x00),
+	ILI9881C_COMMAND_INSTR(0x13, 0x00),
+	ILI9881C_COMMAND_INSTR(0x14, 0x00),
+	ILI9881C_COMMAND_INSTR(0x15, 0x00),
+	ILI9881C_COMMAND_INSTR(0x16, 0x00),
+	ILI9881C_COMMAND_INSTR(0x17, 0x00),
+	ILI9881C_COMMAND_INSTR(0x18, 0x00),
+	ILI9881C_COMMAND_INSTR(0x19, 0x00),
+	ILI9881C_COMMAND_INSTR(0x1a, 0x00),
+	ILI9881C_COMMAND_INSTR(0x1b, 0x00),
+	ILI9881C_COMMAND_INSTR(0x1c, 0x00),
+	ILI9881C_COMMAND_INSTR(0x1d, 0x00),
+	ILI9881C_COMMAND_INSTR(0x1e, 0xc0),
+	ILI9881C_COMMAND_INSTR(0x1f, 0x80),
+	ILI9881C_COMMAND_INSTR(0x20, 0x04),
+	ILI9881C_COMMAND_INSTR(0x21, 0x0b),
+	ILI9881C_COMMAND_INSTR(0x22, 0x00),
+	ILI9881C_COMMAND_INSTR(0x23, 0x00),
+	ILI9881C_COMMAND_INSTR(0x24, 0x00),
+	ILI9881C_COMMAND_INSTR(0x25, 0x00),
+	ILI9881C_COMMAND_INSTR(0x26, 0x00),
+	ILI9881C_COMMAND_INSTR(0x27, 0x00),
+	ILI9881C_COMMAND_INSTR(0x28, 0x55),
+	ILI9881C_COMMAND_INSTR(0x29, 0x03),
+	ILI9881C_COMMAND_INSTR(0x2a, 0x00),
+	ILI9881C_COMMAND_INSTR(0x2b, 0x00),
+	ILI9881C_COMMAND_INSTR(0x2c, 0x06),
+	ILI9881C_COMMAND_INSTR(0x2d, 0x00),
+	ILI9881C_COMMAND_INSTR(0x2e, 0x00),
+	ILI9881C_COMMAND_INSTR(0x2f, 0x00),
+	ILI9881C_COMMAND_INSTR(0x30, 0x00),
+	ILI9881C_COMMAND_INSTR(0x31, 0x00),
+	ILI9881C_COMMAND_INSTR(0x32, 0x00),
+	ILI9881C_COMMAND_INSTR(0x33, 0x30),
+	ILI9881C_COMMAND_INSTR(0x34, 0x04),
+	ILI9881C_COMMAND_INSTR(0x35, 0x05),
+	ILI9881C_COMMAND_INSTR(0x36, 0x05),
+	ILI9881C_COMMAND_INSTR(0x37, 0x00),
+	ILI9881C_COMMAND_INSTR(0x38, 0x00),
+	ILI9881C_COMMAND_INSTR(0x39, 0x00),
+	ILI9881C_COMMAND_INSTR(0x3a, 0x40),
+	ILI9881C_COMMAND_INSTR(0x3b, 0x40),
+	ILI9881C_COMMAND_INSTR(0x3c, 0x00),
+	ILI9881C_COMMAND_INSTR(0x3d, 0x00),
+	ILI9881C_COMMAND_INSTR(0x3e, 0x00),
+	ILI9881C_COMMAND_INSTR(0x3f, 0x00),
+	ILI9881C_COMMAND_INSTR(0x40, 0x00),
+	ILI9881C_COMMAND_INSTR(0x41, 0x00),
+	ILI9881C_COMMAND_INSTR(0x42, 0x00),
+	ILI9881C_COMMAND_INSTR(0x43, 0x00),
+	ILI9881C_COMMAND_INSTR(0x44, 0x00),
+	ILI9881C_COMMAND_INSTR(0x50, 0x01),
+	ILI9881C_COMMAND_INSTR(0x51, 0x23),
+	ILI9881C_COMMAND_INSTR(0x52, 0x45),
+	ILI9881C_COMMAND_INSTR(0x53, 0x67),
+	ILI9881C_COMMAND_INSTR(0x54, 0x89),
+	ILI9881C_COMMAND_INSTR(0x55, 0xab),
+	ILI9881C_COMMAND_INSTR(0x56, 0x01),
+	ILI9881C_COMMAND_INSTR(0x57, 0x23),
+	ILI9881C_COMMAND_INSTR(0x58, 0x45),
+	ILI9881C_COMMAND_INSTR(0x59, 0x67),
+	ILI9881C_COMMAND_INSTR(0x5a, 0x89),
+	ILI9881C_COMMAND_INSTR(0x5b, 0xab),
+	ILI9881C_COMMAND_INSTR(0x5c, 0xcd),
+	ILI9881C_COMMAND_INSTR(0x5d, 0xef),
+	ILI9881C_COMMAND_INSTR(0x5e, 0x01),
+	ILI9881C_COMMAND_INSTR(0x5f, 0x14),
+	ILI9881C_COMMAND_INSTR(0x60, 0x15),
+	ILI9881C_COMMAND_INSTR(0x61, 0x0c),
+	ILI9881C_COMMAND_INSTR(0x62, 0x0d),
+	ILI9881C_COMMAND_INSTR(0x63, 0x0e),
+	ILI9881C_COMMAND_INSTR(0x64, 0x0f),
+	ILI9881C_COMMAND_INSTR(0x65, 0x10),
+	ILI9881C_COMMAND_INSTR(0x66, 0x11),
+	ILI9881C_COMMAND_INSTR(0x67, 0x08),
+	ILI9881C_COMMAND_INSTR(0x68, 0x02),
+	ILI9881C_COMMAND_INSTR(0x69, 0x0a),
+	ILI9881C_COMMAND_INSTR(0x6a, 0x02),
+	ILI9881C_COMMAND_INSTR(0x6b, 0x02),
+	ILI9881C_COMMAND_INSTR(0x6c, 0x02),
+	ILI9881C_COMMAND_INSTR(0x6d, 0x02),
+	ILI9881C_COMMAND_INSTR(0x6e, 0x02),
+	ILI9881C_COMMAND_INSTR(0x6f, 0x02),
+	ILI9881C_COMMAND_INSTR(0x70, 0x02),
+	ILI9881C_COMMAND_INSTR(0x71, 0x02),
+	ILI9881C_COMMAND_INSTR(0x72, 0x06),
+	ILI9881C_COMMAND_INSTR(0x73, 0x02),
+	ILI9881C_COMMAND_INSTR(0x74, 0x02),
+	ILI9881C_COMMAND_INSTR(0x75, 0x14),
+	ILI9881C_COMMAND_INSTR(0x76, 0x15),
+	ILI9881C_COMMAND_INSTR(0x77, 0x11),
+	ILI9881C_COMMAND_INSTR(0x78, 0x10),
+	ILI9881C_COMMAND_INSTR(0x79, 0x0f),
+	ILI9881C_COMMAND_INSTR(0x7a, 0x0e),
+	ILI9881C_COMMAND_INSTR(0x7b, 0x0d),
+	ILI9881C_COMMAND_INSTR(0x7c, 0x0c),
+	ILI9881C_COMMAND_INSTR(0x7d, 0x06),
+	ILI9881C_COMMAND_INSTR(0x7e, 0x02),
+	ILI9881C_COMMAND_INSTR(0x7f, 0x0a),
+	ILI9881C_COMMAND_INSTR(0x80, 0x02),
+	ILI9881C_COMMAND_INSTR(0x81, 0x02),
+	ILI9881C_COMMAND_INSTR(0x82, 0x02),
+	ILI9881C_COMMAND_INSTR(0x83, 0x02),
+	ILI9881C_COMMAND_INSTR(0x84, 0x02),
+	ILI9881C_COMMAND_INSTR(0x85, 0x02),
+	ILI9881C_COMMAND_INSTR(0x86, 0x02),
+	ILI9881C_COMMAND_INSTR(0x87, 0x02),
+	ILI9881C_COMMAND_INSTR(0x88, 0x08),
+	ILI9881C_COMMAND_INSTR(0x89, 0x02),
+	ILI9881C_COMMAND_INSTR(0x8a, 0x02),
+	ILI9881C_SWITCH_PAGE_INSTR(4),
+	ILI9881C_COMMAND_INSTR(0x6c, 0x15),
+	ILI9881C_COMMAND_INSTR(0x6e, 0x3b),
+	ILI9881C_COMMAND_INSTR(0x6f, 0x53),
+	ILI9881C_COMMAND_INSTR(0x3a, 0xa4),
+	ILI9881C_COMMAND_INSTR(0x8d, 0x15),
+	ILI9881C_COMMAND_INSTR(0x87, 0xba),
+	ILI9881C_COMMAND_INSTR(0xb2, 0xd1),
+	ILI9881C_COMMAND_INSTR(0x26, 0x76),
+	ILI9881C_COMMAND_INSTR(0x88, 0x0b),
+	ILI9881C_SWITCH_PAGE_INSTR(1),
+	ILI9881C_COMMAND_INSTR(0x22, 0x0a),
+	ILI9881C_COMMAND_INSTR(0x31, 0x00),
+	ILI9881C_COMMAND_INSTR(0x53, 0x8a),
+	ILI9881C_COMMAND_INSTR(0x55, 0x88),
+	ILI9881C_COMMAND_INSTR(0x50, 0xa6),
+	ILI9881C_COMMAND_INSTR(0x51, 0xa6),
+	ILI9881C_COMMAND_INSTR(0x60, 0x14),
+	ILI9881C_COMMAND_INSTR(0xa0, 0x08),
+	ILI9881C_COMMAND_INSTR(0xa1, 0x27),
+	ILI9881C_COMMAND_INSTR(0xa2, 0x36),
+	ILI9881C_COMMAND_INSTR(0xa3, 0x15),
+	ILI9881C_COMMAND_INSTR(0xa4, 0x17),
+	ILI9881C_COMMAND_INSTR(0xa5, 0x2b),
+	ILI9881C_COMMAND_INSTR(0xa6, 0x1e),
+	ILI9881C_COMMAND_INSTR(0xa7, 0x1f),
+	ILI9881C_COMMAND_INSTR(0xa8, 0x96),
+	ILI9881C_COMMAND_INSTR(0xa9, 0x1c),
+	ILI9881C_COMMAND_INSTR(0xaa, 0x28),
+	ILI9881C_COMMAND_INSTR(0xab, 0x7c),
+	ILI9881C_COMMAND_INSTR(0xac, 0x1b),
+	ILI9881C_COMMAND_INSTR(0xad, 0x1a),
+	ILI9881C_COMMAND_INSTR(0xae, 0x4d),
+	ILI9881C_COMMAND_INSTR(0xaf, 0x23),
+	ILI9881C_COMMAND_INSTR(0xb0, 0x29),
+	ILI9881C_COMMAND_INSTR(0xb1, 0x4b),
+	ILI9881C_COMMAND_INSTR(0xb2, 0x5a),
+	ILI9881C_COMMAND_INSTR(0xb3, 0x2c),
+	ILI9881C_COMMAND_INSTR(0xc0, 0x08),
+	ILI9881C_COMMAND_INSTR(0xc1, 0x26),
+	ILI9881C_COMMAND_INSTR(0xc2, 0x36),
+	ILI9881C_COMMAND_INSTR(0xc3, 0x15),
+	ILI9881C_COMMAND_INSTR(0xc4, 0x17),
+	ILI9881C_COMMAND_INSTR(0xc5, 0x2b),
+	ILI9881C_COMMAND_INSTR(0xc6, 0x1f),
+	ILI9881C_COMMAND_INSTR(0xc7, 0x1f),
+	ILI9881C_COMMAND_INSTR(0xc8, 0x96),
+	ILI9881C_COMMAND_INSTR(0xc9, 0x1c),
+	ILI9881C_COMMAND_INSTR(0xca, 0x29),
+	ILI9881C_COMMAND_INSTR(0xcb, 0x7c),
+	ILI9881C_COMMAND_INSTR(0xcc, 0x1a),
+	ILI9881C_COMMAND_INSTR(0xcd, 0x19),
+	ILI9881C_COMMAND_INSTR(0xce, 0x4d),
+	ILI9881C_COMMAND_INSTR(0xcf, 0x22),
+	ILI9881C_COMMAND_INSTR(0xd0, 0x29),
+	ILI9881C_COMMAND_INSTR(0xd1, 0x4b),
+	ILI9881C_COMMAND_INSTR(0xd2, 0x59),
+	ILI9881C_COMMAND_INSTR(0xd3, 0x2c),
+};
+
 static inline struct ili9881c *panel_to_ili9881c(struct drm_panel *panel)
 {
 	return container_of(panel, struct ili9881c, panel);
@@ -2699,6 +2888,23 @@ static const struct drm_display_mode dt300249_default_mode = {
 	.height_mm	= 121,
 };
 
+static const struct drm_display_mode gpd_xd_default_mode = {
+	.clock		= 60000,
+
+	.hdisplay	= 720,
+	.hsync_start	= 720 + 10,
+	.hsync_end	= 720 + 10 + 13,
+	.htotal		= 720 + 10 + 13 + 4,
+
+	.vdisplay	= 1280,
+	.vsync_start	= 1280 + 48,
+	.vsync_end	= 1280 + 48 + 4,
+	.vtotal		= 1280 + 48 + 4 + 8,
+
+	.width_mm	= 62,
+	.height_mm	= 111,
+};
+
 static int ili9881c_get_modes(struct drm_panel *panel,
 			      struct drm_connector *connector)
 {
@@ -2913,11 +3119,21 @@ static const struct ili9881c_desc dt300249_desc = {
 	.lanes = 4,
 };
 
+static const struct ili9881c_desc gpd_xd_desc = {
+	.init = gpd_xd_init,
+	.init_length = ARRAY_SIZE(gpd_xd_init),
+	.mode = &gpd_xd_default_mode,
+	.mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_SYNC_PULSE |
+		      MIPI_DSI_MODE_LPM,
+	.lanes = 4,
+};
+
 static const struct of_device_id ili9881c_of_match[] = {
 	{ .compatible = "bananapi,lhr050h41", .data = &lhr050h41_desc },
 	{ .compatible = "bestar,bsd1218-a101kl68", .data = &bsd1218_a101kl68_desc },
 	{ .compatible = "dcltek,dt300249", .data = &dt300249_desc },
 	{ .compatible = "feixin,k101-im2byl02", .data = &k101_im2byl02_desc },
+	{ .compatible = "gpd,xd-panel", .data = &gpd_xd_desc },
 	{ .compatible = "startek,kd050hdfia020", .data = &kd050hdfia020_desc },
 	{ .compatible = "tdo,tl050hdv35", .data = &tl050hdv35_desc },
 	{ .compatible = "wanchanglong,w552946aaa", .data = &w552946aaa_desc },
-- 
2.43.0

