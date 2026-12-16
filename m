Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9FBC606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dnYrEYPt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16623112A7D;
	Wed, 16 Dec 2026 16:00:11 +0000 (UTC)
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com
 [209.85.167.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2DB37112A77
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:59:59 +0000 (UTC)
Received: by mail-lf1-f48.google.com with SMTP id
 2adb3069b0e04-5c3a13bd8d7so1510147e87.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797436797; x=1798041597; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Va0O006c+K/39+TL2Ad+MJT/IAIwVvaWixO7sN+PkJQ=;
 b=dnYrEYPttVn9pzrnQvph8iqzXdOw4ChepPxX+6QMtk0ySvrToUOLeKdZwR6gihff8M
 xzDtFU2oX3TzdcRaTRNcCgVZ6bYm6G7zTW0pqWAhcL+MAxXl5bM6g9VcBBTfSo/70X0d
 WHS7viZgD4GMWdsTi3mEAFiwAKd5MnFndRqWr3tiBmK6uVNISASR56v46IijtAKrFXsx
 VTpeahEINQ5M6wkuWCo8X6ffeGILcDfifCI1a5VFk7ySG9nVyp3qppzXJwNTTAlXiYKk
 y3G0hbUujbRpz7Cmp6Tn9vKPVnTWh5NwOOJ+Hk3uFC1kBCbXY1zUxUwHzloGjm3pbjz2
 KBbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797436797; x=1798041597;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Va0O006c+K/39+TL2Ad+MJT/IAIwVvaWixO7sN+PkJQ=;
 b=LLnO0zzBvAqkzmGnXRL8eHp6OmjDpJNpklvS/2QBovR85yBoWHMxCayOStqMyGXmXr
 cFxMJNXZU0J2MgIVh/ngVu8vu6KrdGlvJD/W4ogsZsmi+TaAKLRWj0RADYzQSAgxEiDG
 W/QrUeG5Yup2BY96Exl09cMaY/WOSGPNPA1kVJ/aq/75FtqfhVFNyZIMRi2Tf47h/zh7
 kbeLPziqiOrFtwUtAc+lsmuMfmx7/RlyoYlEHE+92LUGsfkPyCkjA/AeRrZ4LzG2W1XU
 AeuloDl15LoiH2gDOmLd+sc0jKbOLAbAcr1mu4lbt/BKQHGRC7nd0YGQ+jC0JmbHQwd8
 GUZw==
X-Forwarded-Encrypted: i=1;
 AL+hErEEWE6JEOtdFb4bFYyG7Z23kE/udP5yizhs8u2u/QXkgXmvqLlkXUVwpVdOEtZt8JaTiBe1zT+e8QA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHKG1WKfK9MgFuWie7t4pBuBHx0TAH/RjkLEAoZ9QDkMMn5/K5V
 lKgowvHsy/0guugryHbW76znAj7aPKqSEd0F9iMs5H4gIinM/wOxCBAQDIoKKA==
X-Gm-Gg: AZFdTZdgQw8DGb43JEsm+dGFiPKyWANn1sTEmnuomLCfGGZk5y/Q+4ZgiN8a/Mp2fiD
 1ZRk+k1vmsUXFV7aaYv0jACmnWjGwdjbaq3eH4effzPVjbHy0GMDbh2bONiPiZaIWrpTzN1WpDz
 zEzgamGgU1nHbXyj8sAaKsApTn+AnipGe/aBOMSjbPUy04vUIYtRpFQa4mu2RSnyfHMpErBE3oz
 X/NeocBT/wSFSViUa4ZSbCTK2XRVCxHvf75SH75s+U//IJ2W/dLgkK/qqvCfpdHf5FdkqYW3jQJ
 dTwSGuTyANhZyV7Iz0S4qtAD/Hj4wzpJ947rTZtOaSaozn1R/Vm7Tbb03Rg2d1julwHCjjiteC8
 mEMkiYvMAfdf2oTw8s+4pi1SVIxENwWl85WgJRAKp87snzjCvZDGGz8FhYdhf6s8KyNJyD9T6wT
 QfnZaOwpnOS4HB+kAQnHjcrxBeh7lX+wDXs6YnKXdwa4fF0alOegqIesn6dK+m9MoboZh7vjkWl
 jUu2t7OSR2I9OB3s1D5SkGl0b7eNOiI1iXr0j5vdJlNjlXP2L3STXdqjWwARVmBnaOhSJ4ONqAD
 xHmL0XNaUQeOMgyhM8KtNWoDdZjKOT81FND9dyOZEjHarluFnVUhfvW1tP2zpgNENt7SLzou3SK
 7fhvIVtypngqPqf0ZUuwAk+0tnk2iZcQ=
X-Received: by 2002:ac2:4c50:0:b0:5c3:a0b8:a66a with SMTP id
 2adb3069b0e04-5c54bfda37cmr876750e87.40.1797436796693; 
 Wed, 16 Dec 2026 07:59:56 -0800 (PST)
Received: from xeon ([188.163.112.69]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54043b238sm1289434e87.70.2026.12.16.07.59.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:59:54 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Mark Brown <broonie@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
 dri-devel@lists.freedesktop.org
Subject: [PATCH v9 4/4] mfd: aat2870: Add support for VIN and IN-LDO power
 supplies
Date: Wed, 16 Dec 2026 17:59:31 +0200
Message-ID: <20261216155931.420378-5-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216155931.420378-1-clamor95@gmail.com>
References: <20261216155931.420378-1-clamor95@gmail.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AAT2870 supports a dedicated main power supply input alongside parent
power supply for its internal regulators.

Add support for retrieving and managing these supply regulators
(vin-supply and in-ldo-supply) using the regulator framework to ensure
proper power supply dependencies and power-up sequencing.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/mfd/aat2870-core.c            | 5 +++++
 drivers/regulator/aat2870-regulator.c | 1 +
 2 files changed, 6 insertions(+)

diff --git a/drivers/mfd/aat2870-core.c b/drivers/mfd/aat2870-core.c
index 0fc9e18cae85e..183115452004c 100644
--- a/drivers/mfd/aat2870-core.c
+++ b/drivers/mfd/aat2870-core.c
@@ -14,6 +14,7 @@
 #include <linux/kernel.h>
 #include <linux/mfd/aat2870.h>
 #include <linux/of_platform.h>
+#include <linux/regulator/consumer.h>
 #include <linux/regulator/machine.h>
 #include <linux/slab.h>
 #include <linux/uaccess.h>
@@ -307,6 +308,10 @@ static int aat2870_i2c_probe(struct i2c_client *client)
 
 	aat2870->reg_cache = aat2870_regs;
 
+	ret = devm_regulator_get_enable(&client->dev, "vin");
+	if (ret)
+		return dev_err_probe(&client->dev, ret, "Failed to enable regulator\n");
+
 	aat2870->en_pin = devm_gpiod_get_optional(&client->dev, "enable",
 						  GPIOD_OUT_HIGH);
 	if (IS_ERR(aat2870->en_pin))
diff --git a/drivers/regulator/aat2870-regulator.c b/drivers/regulator/aat2870-regulator.c
index c2d67f99498e5..aea9a5526a110 100644
--- a/drivers/regulator/aat2870-regulator.c
+++ b/drivers/regulator/aat2870-regulator.c
@@ -105,6 +105,7 @@ static const unsigned int aat2870_ldo_voltages[] = {
 #define AAT2870_LDO(ids, match, vsel, vmask) {		\
 	.name = #ids,					\
 	.of_match = (match),				\
+	.supply_name = "in-ldo",			\
 	.id = AAT2870_ID_##ids,				\
 	.n_voltages = ARRAY_SIZE(aat2870_ldo_voltages),	\
 	.volt_table = aat2870_ldo_voltages,		\
-- 
2.53.0

