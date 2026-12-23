Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8CA1606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Am5I/ULZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E6CB10EAB1;
	Wed, 23 Dec 2026 08:44:24 +0000 (UTC)
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C123210EA6F
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 02:31:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797993090; bh=bPrEu6nEToaIkOxb1jTJA4CF9DIdyPrToUVcauQr4+Q=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Am5I/ULZH6B3rXBtMYEr0CKFBrbOvDeNocMT/D2wfT7D1Dc5Q8RgPG1qDljL1RlsX
 3uko7bnYq/G6FAn8sDKhLheeEr/PR9+E/xgoET7q0RjoO8TzVMWGX/UPum1VHaWnKC
 7rye0hf92/kSVAavuSt5dzFckmv11WSslOo2JmAs=
Received: from DESKTOP-LIN ([240e:3ba:30cf:4f60:600b:bb6a:ad05:c327])
 by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
 id 7D98BAF9; Wed, 23 Dec 2026 10:31:25 +0800
X-QQ-mid: xmsmtpt1797993085t6js7wfjp
Message-ID: <tencent_E4488F0C7DAA37600CCF721D4B97E7B37607@qq.com>
X-QQ-XMAILINFO: NsrBAUq/C3WwJf/X00H0maYSoRBhwn5ifTIiT81OXhg9ovF5sfpwcH3UrMzdlV
 mdVhHrliVdYKcVs+4awUjZXM5a9GauK0wR+brGAvdm8RgrpahIqHpHpsuqcPxppmvxdtSRJ1LNDr
 Mp13JLHd+5IVMLSh1KkwV388FDAqNB713f7l+wYKlNBflNVoFfZ/VblfvQs/OEQQb6FG68hBd2IK
 ycTRKmIHKnZHZZmFRTy8GD+HnkQEUfiH9+axUkrZPUWsZ29jA5gMiC/wL2tBBFS327zmzm8dOvb3
 AFFmDKx+zoRF+wLvo1do2vBuVs0LLwtiykStktXvcc2nkdltcokCrUBfmSu8kt6oyTlzuRuc9Vkh
 VeQHbBYeDk189heaH63NvaloaR0Gb0wNLmmTNnQYxxN+/ad+pNdsmYnZQYhZSIDX3nZHuiMeFKqh
 uqy6gcJ5B2FKVQc+cmLqXbruV3uVu8KPVfjsbk86aP6VHU9evqrxIK6PdneE1hHhAC8TnFGS5vea
 0a24+ba3xJrHbu8S9UpVGojc0maikihXb+MuNOq2eqqMaIGptgpKH6EniokIZcpJKOCC+m9sxVMJ
 aLvbuG03IyiDhJr0dZNFIdyXX6seJtR/Uoq3h8mBYEx+hwZwj/ZK46K/GOZChaBNhLaeS36a/Vwc
 1VjE2JdoUqpMjBvXVgME6Rz7KrEKzi5BZwa4Q0p2KYfOzRf0knRjkRZ85BOMenrSUPLeZ3e9Qcg1
 hALt3TzIv6zRWs09YOFV+hU2MwxZNofT79zUZUAsV5lZF2OWZZh8HJeDS9wKjWe/4IiYlb8V4EIk
 1vsrYXdY9f0sn28utBhF/Y01X8OMbAK109/tsaYrC4//mksmk4dtmqlPC6Bm690E9U9aNpM4GDTH
 4sv4xS/rVsnoWRFmjfmsXKd4LfmrdWEwnmiyTPBV9D6lir4gVVViWHkwafvAxoFrxX72F9V9Rjav
 5A0uwcp0pfy0mbCopaEdDx+K9gBWn0B1DOMiN686oq20mPXb6o4KaierKyTTv0YNlLGCKZxu0XdQ
 kSszG1OxIZ4S6FO0clAh1v3bx53B3DoXqY8MVbnFcsOi7Fchbz7rgfdGp5I84QOU11gDE0wyxekZ
 TfP4fOfm8vRJvUZYJVSkYHOuEm2GcT2lhdiRpXJ5m0+2vypaun1Af2tT+TrNG0ZvSo5MEpYhwtMJ
 SwYBf5b4FJ7woXPYwmc/dvELkj
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Zhentao Lin <173039613@qq.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, linusw@kernel.org,
 brgl@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Cc: dmitry.baryshkov@oss.qualcomm.com, 895761900@qq.com,
 dave.stevenson@raspberrypi.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org, 173039613@qq.com
Subject: [PATCH 1/6] dt-bindings: Add freenove vendor prefix
Date: Wed, 23 Dec 2026 10:31:00 +0800
X-OQ-MSGID: <20261223023105.694-1-173039613@qq.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
References: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: SuhaylZhao <895761900@qq.com>

Add the Freenove vendor prefix used by the FNK0118C DSI panel bindings.

Signed-off-by: SuhaylZhao <895761900@qq.com>
Signed-off-by: Zhentao Lin <173039613@qq.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index a7d2f773d..2f0c86129 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -636,6 +636,8 @@ patternProperties:
     description: Freecom Gmbh
   "^freemobile,.*":
     description: Free Mobile
+  "^freenove,.*":
+    description: Freenove
   "^frida,.*":
     description: Shenzhen Frida LCD Co., Ltd.
   "^friendlyarm,.*":
-- 
2.56.1.windows.1

