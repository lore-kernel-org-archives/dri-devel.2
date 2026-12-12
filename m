Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2456A606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hGrTGQpv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6205610F87C;
	Mon, 14 Dec 2026 17:23:42 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90B6910EA19
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 22:50:14 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so1320835e9.0
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 14:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797115813; x=1797720613; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=48VZ04a08PWfLnMTPT/BI7JAgnKJ0+B4WJ+fBQPDefw=;
 b=hGrTGQpvoEC0i+Db5riNV5Kfx91Yd3p99cC0tODzPCo3hxvDF0X1/LsPxJEWGUVYtW
 S9PkTiqI9zSCwSmyFli04/Hr0BT8MdJgdpr6+Y9V/G8zXnlCfGrojN7UfxteQsA8zXki
 IIIYFbymgI3dpwzrTaLaY34s/7j56t8E/nBdeDuN4irh3fYZNlh20f4FiNh9NexvNi0z
 Kj+pBXwj1oyvMliXk/P3KsTyCowj9NuU5MqJJXsh4MdrQWcTNjRbQ4rMAXiOEw0NxO7t
 1dGVvN46H7mrKgGjyY5chDu8nrgY4YWxx59oSJx+A2GOCYEYoSEsMZGZ3ZF7bljBNSaE
 CMuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797115813; x=1797720613;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=48VZ04a08PWfLnMTPT/BI7JAgnKJ0+B4WJ+fBQPDefw=;
 b=wrCyHNNkIZh519mwk5aQNbO3CILGU92/9rtE6+FT0KRjMZqq/0BGxtROj/QVCBT/tq
 E0b7O7o4rbfhcz5tw6+DNq6jAMepYUcGhWxKa4zBMESq4EdSzqKrr271Uol7+y3taEWm
 OGwJ94m228aH22lFRBfepzJxuXSU6BlH7NylvwKvwjU38N37vZ27ewcd06/uNlAeqdIP
 pjJeZjdh3IQs7CEtgUax8Kg8acGycVy/rySHqyfpwZVWvMb9kB2zdSaLsW8CtvJRlUA6
 v4fb7SN0xaP20aPhy2wnaL3QYrF6MsDKXrcVUv6eVCLiTnMnaQ5QWRtMfUMSERNbrYd4
 muCw==
X-Forwarded-Encrypted: i=1;
 AL+hErGWC0HcpvmqSMP53nt4pGNogqKefrR3yyfd0VmYAFr2g52FWZBtAL3lGAZVfdChxkCsMJMfcDBJbPg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8Ito4/OhTWZyauOqW8dVDG8kOEPgPHKwP45W3cfijK/24H/Cxj
 A7u8VVCcEOJwNIufqonEHTzhT5Zjti1+RpymwtbTF+KuDLCvxeSsq+FkTJN0DWH1C3OstcPP
X-Gm-Gg: AZFdTZeY7b4Ntmr+/6Qhr/5H8S+BVdMQfjezNmuHRDRsJg4w2SvD16J7ivpTHC8KYGF
 rbWCzN/CaxcezPtq4nTXjsvP7QSYIb5wwvrbQSQpa7lPZ/4LPeFrHfRLghDW0Q8BIX2kuZBZVcs
 ADyBrp0Gmv6H2/cz+Ae7oQFxkOm0/nFp3Grj4fWUfPuJ0c2yY2++rK3omHiGn2Dx68VSVHR1syI
 ijRlTbE0JejJ7izie2cCa8NXTDcNDEsm1AzyqIauJmDzJTPRo/OiV1EU4V0+ek76goCBC+V7Mej
 NqnEMLH9TdA7Qck3o5Sxu0BaYJPp27/bBj9/oSAFJPDUfU+0T/hAuvrnmLNZ4HGIjje3Bbt30Cs
 68VbreGDWH9Mgt5ZUtFFfyaS6+KNgsFojdFKYYo07chj1exTIlcC5uLPLiraNRfLzIhByRislq2
 REuIhe/q1kBxBkIxmiqVwOshFhhSdLodpjZoHjA8W67uKBMd/UOGI4Q/BaIFtsEar9qUBSirp+J
 +aZ7gVfvw8wkPBlMsR8sOgiwIQxu8xOAQoFHoyPz8dS2wWhJ92/4+czEQYjXd+QsrxOw0q45UJW
 SqzuLacNQ2dAJ1WAKn+fZP5mkSsYXI10Xsky/i05OvEbJK/94RdW2adNLeKni/3a/qn0hYP2+J3
 s
X-Received: by 2002:a05:600c:4594:b0:4bc:1aec:987d with SMTP id
 5b1f17b1804b1-4bc31c39515mr72635485e9.14.1797115812823; 
 Sat, 12 Dec 2026 14:50:12 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm164040165e9.15.2026.12.12.14.50.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 14:50:12 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org
Cc: javierm@redhat.com, devarsht@ti.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Dalian Good Display Co., Ltd.
Date: Sat, 12 Dec 2026 22:48:13 +0000
Message-ID: <20261212224815.548589-2-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212224815.548589-1-pmazzini@gmail.com>
References: <20261212224815.548589-1-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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

Good Display makes e-paper display modules.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 71c4fecc30a3..c0f19ab85915 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -698,6 +698,8 @@ patternProperties:
     description: GOcontroll Modular Embedded Electronics B.V.
   "^goldelico,.*":
     description: Golden Delicious Computers GmbH & Co. KG
+  "^gooddisplay,.*":
+    description: Dalian Good Display Co., Ltd.
   "^goodix,.*":
     description: Shenzhen Huiding Technology Co., Ltd.
   "^google,.*":
-- 
2.53.1

