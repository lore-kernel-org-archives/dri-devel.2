Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F177A606A327
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 11:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QBX0pfz/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4BD7510E683;
	Sun, 29 Nov 2026 11:37:45 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97B8110E67F
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 11:37:37 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so5549634f8f.2
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 03:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952256;
 x=1796557056; darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
 b=QBX0pfz/XOr4Iy/uvdXp17z2mvQJziWdNZzHflFuJCz2hXjf9E7YO2BejPjeqrUXSb
 4bDUWDu0Wos0nR0ssMw39WRR8UWmzvHh+AqMPDqHG5QRH33QiCdpDuRnYvUz7r5mCU//
 kG/b9zVv7f5h0aLO+kJ13HZsyC4eOpbTb3Qb/YC4qrbzl2/vKhahHthu3vqZvPOkb7dv
 tefyD+gqWNqQwfaz2Ds6g6fx0m9k5W2Vq71xX0na8uG6NIXrd6SvLGLOfr7hFLHq4aQn
 5dQPfftiamQMB8qRJoYUR64vuoMdRlXfgmsPw9zPylET5xt36BPNaagrOvc1Z/cmLRjF
 nMww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795952256; x=1796557056;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
 b=L6t/fafcTmslBqbtxT7Zq73zuEk7WHLEi6q6jTuQn/v6DAANIXImIzI823SAWeWd5y
 VTBxWILLPyI7qPoyQ40l76OfVBHgg+Ix97drQAa9cijcb+GH2oCIUYAmF1pCGteWH7FF
 tnjQleuambbC+cOFq3jeZbbd2vZ3KTDakyQvpI4U7rSSbIHAKcYJQssRcPDhM6pjsU4u
 cj/s2XE8sfcqft50ET06M/Q1v1yxlB7VhxlAQtUwyW0MfptRf9PyT39G5gBoeS6f3HVf
 ZNp1l0+nuRcNECaE2r6lmvA8/eyFEu7NptbQl6Npd95EewwitWog7fbFtAN9jccNrnXd
 8LuQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHetuTH21hGub7nByWS22SKafQsOIY0A2Z3dtcaFa0dpnv8xJwPiLreB2RvzFPU4GL84ampXht35ik=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+qy7R8LErEOkl9gw+myeKHrWlcHf8qtpALmb9TiIJCP27GBE0H
 Fp7MIZqf92cX+xt7vdIhjfMeSpWnU0vF3zmg0hfjQdqEd2RRccEeKwQ75bhvKVIfSOY=
X-Gm-Gg: AZFdTZeY5RhK1zWTzkseIm35+q3EYjozwUHFbDjvtBEDdaSMDRpuT99A45dibX19jCW
 Dx0s4xY8P1XuH2+MHYaV4buDrN2JBc2IlaSMkEbSZsxy3jgG5mRrwdNPSsejt0etFK0/ZVA4L9C
 cTb0iFeNhJbX6IbxwJcUtcAA/AZ4aayxpu5A3bpF44VtulHFNNEZfe2zcwKNn+cu5C4qclxK8Ga
 7HiyrnuC0PuKQ9xRc4RPo6X44s2ecwNHv4isv/1eh1K2svaGHq2KGv9RyLAgBX1HqWEVphuMOEl
 cSXaw3cp6opsaSj74IxgdEB6SX6/pzEu5T4k+7LbyuiHnqeL91y5E5b9UxHARA10Iovmw9F7zcU
 b9myCCwSAo/1uyGoMH7+5uBDXZSyafMJuE8U7V5BR6lI7fbCaHztO+ppmrV00rim0tKC4hgPWrl
 O97Jinz9oxNONjxvOKPXw1a5IQ++BWxc26NYpj7CZ4u3ieBCVjas3jN7yWScx7tZbFBoyLaNXCd
 1V6zlKAB3fFH556L0xL4aHsOUm6ecqnKeOsxPUo103w9oQ7+j3SOK6/ZlgAKdAp04jaDD2VhKHo
 J4wZkH04igDCzSSewyWwMIRKTHuEXw728WcCamfPk1j8PDC98810n3IhQmaUvT56jTh5pxZV1WG
 EKPgaAWwgqBJd9hnfHHGcOX6SBJ1mtuZYOK77YanjB9foFiIA5g==
X-Received: by 2002:a05:6000:41d3:b0:48e:d36:77 with SMTP id
 ffacd0b85a97d-4abaa97737emr58068157f8f.4.1795952256014; 
 Sun, 29 Nov 2026 03:37:36 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz.
 [46.135.55.250]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 03:37:34 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:47 +0100
Subject: [PATCH v4 14/14] arm64: dts: ti: k3-j722s: Add second submailbox
 to the C7x cores
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-thames-v4-14-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For firmware that uses something other than RPMsg for communication with
the Linux kernel.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
---
 arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi b/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
index a59c3648d805..611220ff2655 100644
--- a/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
@@ -86,6 +86,11 @@ mbox_c7x_0: mbox-c7x-0 {
 		ti,mbox-rx = <0 0 0>;
 		ti,mbox-tx = <1 0 0>;
 	};
+
+	mbox_c7x_0_client: mbox-c7x-0-client {
+		ti,mbox-rx = <3 0 0>;
+		ti,mbox-tx = <2 0 0>;
+	};
 };
 
 &mailbox0_cluster3 {
@@ -100,6 +105,11 @@ mbox_c7x_1: mbox-c7x-1 {
 		ti,mbox-rx = <2 0 0>;
 		ti,mbox-tx = <3 0 0>;
 	};
+
+	mbox_c7x_1_client: mbox-c7x-1-client {
+		ti,mbox-rx = <5 0 0>;
+		ti,mbox-tx = <4 0 0>;
+	};
 };
 
 /* Timers are used by Remoteproc firmware */
@@ -152,14 +162,16 @@ &main_r5fss0_core0 {
 };
 
 &c7x_0 {
-	mboxes = <&mailbox0_cluster2 &mbox_c7x_0>;
+	mboxes = <&mailbox0_cluster2 &mbox_c7x_0>,
+		 <&mailbox0_cluster2 &mbox_c7x_0_client>;
 	memory-region = <&c7x_0_dma_memory_region>,
 			<&c7x_0_memory_region>;
 	status = "okay";
 };
 
 &c7x_1 {
-	mboxes = <&mailbox0_cluster3 &mbox_c7x_1>;
+	mboxes = <&mailbox0_cluster3 &mbox_c7x_1>,
+		 <&mailbox0_cluster3 &mbox_c7x_1_client>;
 	memory-region = <&c7x_1_dma_memory_region>,
 			<&c7x_1_memory_region>;
 	status = "okay";

-- 
2.54.0

