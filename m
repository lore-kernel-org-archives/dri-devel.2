Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A284606A69D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 06:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mXfDd98B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 52CA110E14C;
	Fri,  4 Dec 2026 06:06:44 +0000 (UTC)
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com
 [209.85.208.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C26810E14C
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 06:06:37 +0000 (UTC)
Received: by mail-lj1-f173.google.com with SMTP id
 38308e7fff4ca-3adf9b1f5aeso16488751fa.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 22:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796364396; x=1796969196; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NNR04QZF/LWiSz9tcXSe4C1LZY7IOvJpPCmoesOCmYQ=;
 b=mXfDd98BcVQwy8JqWsyLw800gcLrf10beaz5anH9IFypiwOPpx17Pddi4qclgGr3aU
 8ujInTr2SXltOSXXEus5b7qINgSWpJCWI1KYRsX4n0gkXNHDcHAg82GGvPLQD7CRe9rp
 5bY9Y7e/YIluxGxxV40dcajxOvUGpDs5vTKUL+lqR59i2INodTAvWVxXhemstkqRAEzm
 VKpMAmu8FV31XmOlRjbXQdcLYDMIi5Re87+KpSWQcsFhsPv3r5xCtHQEccslzql+L3fb
 2PwxBCa71Gj/n2t0lFuyTnXuKKePhYv12zqaOYhM1SgLJW64ZbTaGXI5AQw80mtE2pTl
 TSRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796364396; x=1796969196;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NNR04QZF/LWiSz9tcXSe4C1LZY7IOvJpPCmoesOCmYQ=;
 b=WZsXaj4SqiWk+iztQfOAngz/dtjW2YvsL+Px9FIR77ADUpmx6OaJiP1DGdKOZpH8u4
 xhiSx1UFjT9lnQi6tT0QSRjEoyLuQeQTawD4n93cQb1KAiWyxzt1iLsKfph9rf2Qy0p8
 zpw+H5TEldgfjTjjgdMenk7GH90lY2hbNcQzMWhEjjCiN1DyI36zvlZteeBnxXNzh013
 n9aYdqV/spe/QxaaXNn5+a5iUI7LHlUuPbDwe2RzxPnpVNVt3oIb75x3BNRbspD4fgNS
 qUtW0cPLY7WS4z/14R3eyJ8HpGNkhyUt7s9sy8Je7XNgKrzao44/621rvJG1wyxZHEUM
 Qlyg==
X-Forwarded-Encrypted: i=1;
 AL+hErGSkj+NZvVqIbOrdO1cWkingfjgBDfvifgN5optJDyUspqbkbUEjAboy9+lEeOdDF0RJID33UtLUmQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/TrrNxFE61zIgKCdwAdlJ+PfFZM67ExfnCB/KKf6QJITqt6OEh
 rG0UYETld8nhN6Bqzb6sfK4jeRKWUPT8pmFgxsyHniyUYSVjB4h/Uo+Y
X-Gm-Gg: AZFdTZeF+nfpPNe+fPpajmz8HJLPgK1LMKdWUY+FihQCMiH9UQuRyacHd6HLlsN5tZ0
 dNtEB4yS1TOjf0UkrWygNQ5hApT0c9i/mEvcyOmE8qVirm+3U3HUX8om4fCgDktSG8LhkPs2vGL
 p2z7/SwdIqc1ATKavDlQnjsIjGjWbqnHoNwFdJjJK276UbzIRFh1gVCTKZnZvxu6/YMCsynzJVg
 p5KoR+xyxRyj08oytj7VB1hJmbzGUQkUg4XV0tNqAfp85URrF7WKkmIXTqDEMa5RcD/PGHi+7rm
 pkn98VjYEAT0FI5Hu3LJEUAZAk9qr5W4Fb1wweOvi0ijMvyiwmGLOZrfGd3+Qtq4xQ1+qTP/wrl
 7Lo0C/H+lIA9P7lnKBvqzJSiMt5A1iO+9/JrpblZJdLUpzAL3y6jls20pxZOrqsr4xGCIpYp8Jw
 6jzQ9GiNrT2SGFEAoqk8x53FdmTDJLXmPx4sTlXOo7tcNsTRpKabzZHW2NksWiVbLRt5LrAyP0/
 IEO7O6XtOFNXumcBCJ57qzEXRJ1+ho2skphKXKNd+QyxXAIRFLDlk5e3EFuXAORLBiUm/2rPpTE
 4ksqIWLNCwhNMMr0AYZ+RQvz3EoFTuojkT/SGGVrkB6OnEZbzeeUSWB4yHiP2Gn7MURvZgpo5Nh
 X/mZMe7BhXXEuqZNB6IBWJkrWG9rwpwc=
X-Received: by 2002:a05:6512:693:b0:5c1:5b06:27c0 with SMTP id
 2adb3069b0e04-5c385f4676emr155254e87.3.1796364395520; 
 Thu, 03 Dec 2026 22:06:35 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c384aa35a4sm340857e87.69.2026.12.03.22.06.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 22:06:34 -0800 (PST)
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
Subject: [PATCH v8 4/4] mfd: aat2870: Add support for VIN and IN-LDO power
 supplies
Date: Fri,  4 Dec 2026 08:06:05 +0200
Message-ID: <20261204060605.20688-5-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204060605.20688-1-clamor95@gmail.com>
References: <20261204060605.20688-1-clamor95@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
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
index f5409dd91efb3..9017960ee73b1 100644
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

