Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5474606A686
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:29:47 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 337F210EC1F;
	Wed, 30 Dec 2026 10:29:47 +0000 (UTC)
X-Greylist: delayed 369 seconds by postgrey-1.36 at gabe;
 Wed, 30 Dec 2026 10:29:45 UTC
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5823A10EC1F
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:29:45 +0000 (UTC)
X-QQ-mid: zesmtpip3t1798626204t9934ae52
X-QQ-Originating-IP: zre6eaMb5JntguC6iS68/vorFcdQGG60IrQjh0RGgBY=
Received: from [192.168.30.32] ( [localhost]) by bizesmtp.qq.com (ESMTP) with 
 id ; Wed, 30 Dec 2026 18:23:22 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10052174718892033065
EX-QQ-RecipientCnt: 25
From: Xilin Wu <sophon@radxa.com>
Date: Wed, 30 Dec 2026 18:22:58 +0800
Subject: [PATCH 5/5] firmware: qcom: scm: Allow QSEECOM on Radxa
 rCore-Q8280
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-b4-ps786-dts-v1-5-75d7b44a4204@radxa.com>
References: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
In-Reply-To: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Songjun Li <lisongjun@radxa.com>, Stephen Chen <stephen@radxa.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=943; i=sophon@radxa.com;
 h=from:subject:message-id; bh=K3uodKk4SUL6WPo8V1W7qS+TwYuuASj6S1S8wtpdfps=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNkmt9tPrY0R3r19yYfV8+83L3qxttc+R0c94PsZ6eWzP
 lyvfffZrqOUhUGMi0FWTJFFIZ5hLntl7rWnYqV6MHNYmUCGMHBxCsBETkcxMtw4yjDNxEHwysOn
 keGee1i+uQg+EE9htskRYJ3oYFN15gbDf7+9Vff63v1t2rlxKePRgzO2aV9c/nNa2yn+M7abOFv
 3pTIBAA==
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: N/DcPz7jUYXlRpKxvpzHz8cAnqKUFw3/rOukfgOU8zMEYFqKgqkq8gJa
 jDR/ifhZ8c684YyEAS0vxeHJp4UX94xRYsQlocUqxnH3m9chsyCHnhzChFOSoLm6recbZKZ
 hu6m+MQ2I+RaPvoH1k0V2wKM5oLkdoWA0jv2S41jj2T7B8P7ASWGZpl5Ji19sxDcC4Frzis
 vUcMb8Q3MGVHnXrlpcsdrvfrvpWEna01HCwEKRE42zW1MefFv2ktozsFNe7hHgnc+v2SLE5
 ci5JDAGH6behiwqESEXgBo/HNbTRTNQ1GwLBx5pbMR47IjcnTF6D4yrlSmHZlISj0czRI7D
 NepDaFGNjL8PkfjMbH3qpfH78F1VxgFBf/CswunJlWdsqtxe83OiEbzBian7bvcRJULsqvc
 10dUvzKEKOSGN6bd9RcDcfA+XoSkpgdclPWFZNTvMjivuD2D//iOJI+xFKHqynBo3yC5CFQ
 zWKfOiBxGbUJgOns0RRbgin2xLdCI6X2CJlWPSfsPFdYS6PSO1xl9GEcTxsPPEXb5kERYWP
 g5buz+cHWnBOdv186Kb8UKmA3/h0tD+vCy91Cg8npVhAE0P5lZVidGw3SjW2Qzxl1rTBMCf
 /cSCu6eQGyA0ZVgUZRsrjlIBQDbp2iU7/GL1WiUs0Dinduqxhld2w1NUUmAWGAQZAV++jdD
 IHWCf84pB2kB5Uq7BhokXQkcYFwURo6BlAjcrTCBx6c8cXAFlolv/M2r8U8wbOiUaoDdZIY
 CWwfS7IjBR6jbaj+PFEqCli5GyZKrj+tPGv5vu0V97cDs/ckCgwNeN54jBB41HX5i0T7WDK
 zZm20ZQfCkz3SmALr0jWuKKjFnHm9TDCGEIPlrdvr33XwdtDj0nMYGKsIcAImasp+usURzf
 uNO6wNFQ4ed3jodwBmoE8xUjZu8zT1XmSmzkLxFapBw8rNhsd/M625K3W6/nqQj8+WyT11t
 nsInwUaMU5wpns1I7eUq/fPRlgRWt1bCO4jsJieHYqO8iIFLc+b+rGlrNiHnuJOfWK1pZQg
 Ws2QhNXLkJz4nCZ39/CSKQbYLIB72dP/zbGNpfLxPvzA4BIQu47ZRZfq/QRPen4UX3LrBXn
 yPpE6snWE0JiUhJASjnDtSKnccFBWb0Tg==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Boards based on the Radxa rCore-Q8280 use the Qualcomm UEFI secure
application to access EFI variables. Add the module compatible to the
QSEECOM allowlist so that the uefisecapp client can register its
efivars backend on the DragonStation 6 and other carriers.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 drivers/firmware/qcom/qcom_scm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index ee2d801892b0..862db6779093 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -2273,6 +2273,7 @@ static const struct of_device_id qcom_scm_qseecom_allowlist[] __maybe_unused = {
 	{ .compatible = "qcom,x1e80100-qcp" },
 	{ .compatible = "qcom,x1p42100-crd" },
 	{ .compatible = "radxa,dragon-q6a" },
+	{ .compatible = "radxa,rcore-q8280" },
 	{ .compatible = "samsung,galaxy-book4-edge" },
 	{ }
 };

-- 
2.56.1

