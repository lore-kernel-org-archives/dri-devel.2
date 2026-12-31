Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C8B660A2607
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 06:46:04 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B78410F22B;
	Thu, 31 Dec 2026 06:46:03 +0000 (UTC)
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.154.209.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADA8D10F281
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 06:45:53 +0000 (UTC)
X-QQ-mid: zesmtpip4t1798699514t94f98207
X-QQ-Originating-IP: oPBmeWYKwcnIyrLXHRbSeAVGDTePm3qXftDTornzmOM=
Received: from [192.168.30.32] ( [localhost]) by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 31 Dec 2026 14:45:12 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14390965779219674362
EX-QQ-RecipientCnt: 25
From: Xilin Wu <sophon@radxa.com>
Date: Thu, 31 Dec 2026 14:44:34 +0800
Subject: [PATCH v2 5/5] firmware: qcom: scm: Allow QSEECOM on Radxa rCore-Q8280
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-b4-ps786-dts-v2-5-c78590cc480e@radxa.com>
References: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
In-Reply-To: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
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
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNmmP5+c+XFKM/J32u4vv+8t+aW1+cWLzWz/0z/GnZjKz
 30/RIjlXUcpC4MYF4OsmCKLQjzDXPbK3GtPxUr1YOawMoEMYeDiFICJ1Okx/E+eFcUced3XaePj
 2SGB1VJVc3yuSUu88flRvCnnSodPjRIjw7y5RlNe3qsQivt8OUlYOHXzIkX1z22+xzzDhPQCE5u
 6+AA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OezpMYl8oadHuQFckxPvX/BjTwhY3HlU90Jf5v3YCcPQq8rltHmjuv0q
 Updqu9WDSDg3NqxFJY7WXEZ/G3lV+u3xEbSwTSDqyxmze+eed/pouXnpg1sFv1fe1iBnOrr
 Q54cUDs7oED/duUUIaq1JRYMKmjMiu+CZYpTYn8tPv3mnLIwoh9yCa+xHDBe5wz9D7DlxUE
 zk+v9PrD80iwFHrm4PFkcOWspGijivIyXlHO/sEOoUdFTW89tBm2ZiR7ieIlmF9b5wjUCQ7
 ZdTXY45A80kHLEE4Y4OmKKWVLVVWZbi7v3frF8MF/CuI4p0f8QiERqKUwWyxrhk5fukfdiV
 EZuxzWDL+dGvxvtcF/1NQzvj/tsUrLoy7aUgnHAfhEJlg1PBDf3HYRuwtZQopHDAFlcvAST
 FgLMtQHuM4FbYMhUwW9YXrZlRvlxSl4lYJN6sxyUi7X9gXXS5f10GkD66fH3/QfEmzNAxKo
 RR1jNc3+ElDu/rrWDJOeoIN6YwqN42zRSDZGzzgC5pLnbNExvs/JRpePOOp+WPxGQi1ykQJ
 sO5/cVYfXKlnBZbDv14Kng+WgwEUxzO7Jqp1+7rFIsWqKG7w/j+ejrNWuti6E7bxNOCy3kt
 8AeKQWofNL3Qcuxa3lNcC7ippwQ1UH/K1LWS0ZUTw02fWDc420D3YbBQNR3l3hZco8fK7oK
 KpTrI99mqAr9pMPqrX+mwVKOiVeCqK0s0vk1axA+pNz90u9KFmb1outJp1n6VPuq3zzMzVq
 bjtl+rVzU3nGjfxQ8oaNn/HqrA+EU7/BdS+JI/VaZGwiq71oCbdQI8xSmlW9MGtTmOPh/hE
 Q+wBOhFo3culFcijetNVyi7+N2/utShyIBJH7VyPFiQOFazipZd4V5jOgUnK1NFxnkk91QB
 Ax9b1uZYGVBqawMiJla53f8zDQh548Hfmfk6DwZFltTbnHlRSDpl6axm+B9YRnAFk4xGk7T
 sZpnrLDeiEx1SiV538IagbOgOY7BnZ+nvzt1EXK2qJB45IkOwgyWuo7UZyl9EQSkMsMcT1i
 AkoACA9Pxy6lF8ysg7a6cKUZOwHvXvfYXHg2PRrezshVCewBfdNH1dinagjtY=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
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

