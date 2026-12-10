Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D11606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=SIVgDYPs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7AB0112B97;
	Thu, 10 Dec 2026 14:51:31 +0000 (UTC)
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazon11013035.outbound.protection.outlook.com [52.101.72.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97658112B97
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:51:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pg8+Tb5h8tScB6Bb6531OdWM+JPjoEPxDtDhsQ7qwcZRoJK+aVfGM5Mf7C1Q4zM1niju3LTI/TV7c+DPNeWu0xDMjGh4+BR0WN+/ZoQhw0bSdPUUZmdCFdPWP3DgoM4Q9kWd6Jpe4AL4UOOE0PWtE24Lx5H8p4TokIhpopY6zOLMOHbl46AdG0BQ7NxoTSmrbSX3tZFUWBe2PhLKYhow+zZzjnWYrTIeWwtdWR7OeQUlqrj4IGxNGhOCUrzhAswxJSHC4voweRv/2fsWimWcYSPssJ6xFPUn0YXaWlfuZlDC7Nh8j4KDNE8rjy+Hosm71KDJt0YV0V34jQUy/KTmlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ONe4e0RBtmtDyzyYKfdpaYBB8MHXTzS8lo/uZ/wsMO0=;
 b=hebQf6oCuopWN3JfI4rHZRZq3Bcobqhc+blnINGhx3bO/Xar+amSGcBQspliNL/0pXnU8Q2CvBGsWtmzaHY3ir7PexN4fs4Xc2/GJ3NZvXobtIKQSmRu/iKAoisHcV0DOycM8ApDNTHlZsGQHJj/HX84xwplmYK1cjOW+40+UUp9rfCCHFvm0rdMngeTkqnLI6yWMWa+mw+L6RtXJxUppXxiwhdaGE4R9tFWCBgTR8iiTs14mYsWMWF9MZxpEPzkEGZteMnKwucsDBAC2MVhOJw37fmEAol7mdYoLGTzPYbVN73IIM5aCY7HAv+qlboriy/8AtNsTKMqVYmWu88zZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ONe4e0RBtmtDyzyYKfdpaYBB8MHXTzS8lo/uZ/wsMO0=;
 b=SIVgDYPshP8tnBO/xCvdzwPDRiSQbhuBm2RSLs48Cjvs7CbTvqs5aeXGAdGP38pjUwUpB65IgTIdIB5TuP8TS/mVfjLysdSSzyXN/M13g4Q8+aDAx0ASUG2Pa+GOUv3iDK+J6k86yKB66SUy0eXueyr6ytNyC7G4giJlKSB7k/usJfu7k0KTpPcLmNthqfl02iBehB6onI1R/mNGwthThlAL/+1SLhOMN9u6ElMFrdJYB05+/4rWDlp/mGMbJvlVKxLj6G4Fg3NogtoN3HGmRcjb2Z9HxJtQiysCUZilheB9ENgfbdroZsHosNwLAR4z7qydmfRKw0VdghPBR9/IWw==
Received: from AS4P190CA0050.EURP190.PROD.OUTLOOK.COM (2603:10a6:20b:656::12)
 by GVXPR10MB8800.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:1e8::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Thu, 10 Dec
 2026 14:51:20 +0000
Received: from CPH1EPF00000523.eurprd05.prod.outlook.com
 (2603:10a6:20b:656:cafe::37) by AS4P190CA0050.outlook.office365.com
 (2603:10a6:20b:656::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 14:51:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 CPH1EPF00000523.mail.protection.outlook.com (10.167.241.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 14:51:19 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 15:52:30 +0100
Received: from [10.252.31.43] (10.252.31.43) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 15:51:18 +0100
Message-ID: <781e98e3-6e0f-4d2d-b454-cc8f30eb4095@foss.st.com>
Date: Thu, 10 Dec 2026 15:51:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: linux-next: manual merge of the drm-tip tree with the drm tree
To: Mark Brown <broonie@kernel.org>, Danilo Krummrich <dakr@kernel.org>, "Dave
 Airlie" <airlied@redhat.com>, DRI <dri-devel@lists.freedesktop.org>
CC: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, "Linux Next
 Mailing List" <linux-next@vger.kernel.org>, Pengpeng Hou <hppiscas@163.com>
References: <axq3MliwtNjjHPNt@sirena.org.uk>
Content-Language: en-US
From: Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>
In-Reply-To: <axq3MliwtNjjHPNt@sirena.org.uk>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF00000523:EE_|GVXPR10MB8800:EE_
X-MS-Office365-Filtering-Correlation-Id: c486b63a-8a19-4366-5790-08df56cd0d11
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|56012099006|261009223027099003|13003099007|22082099003|18002099003|261022075727099003|10067099003|261102123227099003|261102130727099003|261026121527099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: PLsUYdQmHxDRlLXSPzVuSBFd+mhw3R7gVlR9wy44Y4K04AUQ7ic1eCtzY0BxM+m9kTe0cF68KCBfRnwscbnXEPO5j+YKzxkHZeeNV43MLfTArYAMVxlgfs9mBqC45ik03ikR4Sk2GSmRHl/8g03qj0JAsTk/TRiN725zCzKublRv5G4CFSui+nqXrxeh65w06Eo9gIv4eq8W2fd6NjYZ2u81pUp5pl4dg4U4A8Li6O1lbF7xEUEHX3zMab4PtMGAt0G2pwp76Yr7LyPi8/5kxw+1QTP4Kgg9x7rBXZRIgpmDFOfA/TK5yCh/uxyjW/1qZ/fuIGoC9kOw5D6OiCTwHUmm+7UuccEQB/JPLxQ2nEIM8tn4eFolJ5K8axW6SOYbTcYJTmzW4BvPhaTYnFifX+G7GVoz3lmD+DCZcM2+Um4XuS2TWUoUvEsB6ywqd7VWfds2KrKwYz4y9NK8mZWS3wOJXknJmXHhDxoSWKhyL2Ynh16bPgVT6J6y2Ex4jR1CfXont3df7kb8LY72zQzITpB2Ig+qiD9Lb8j+xUdHaXiCuw1/1kLVJuKFpmvtYXYptt69HG0HN4Se09fWqfJKrKqlDT9mgWAA2b6GCievu6HXQCqLmfeA9MGX9UcmpIUA0ealyy9UWuOfDX1hsVqGPQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(261009223027099003)(13003099007)(22082099003)(18002099003)(261022075727099003)(10067099003)(261102123227099003)(261102130727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mOIUt7LaykcwopNNgFJIwEq0TPhjCFoOM9W7X0DSXjEIT2nbC/1Q97yNmzHU8yilUyW1F4drzVbl0b3pjF93739tPCfMneu0GKiVlznlLmTk87fKxB7Z3VOnKXRreqTq3KVRT1BlWgOZW40wXA2dyRzC9q6sdg4tj4ms7fxV10GbOYFDqz0iqIbIhAaMrK870R442QKNBo/rLuFEWIdK62NMFSyojk88E8PZGwcupZcMevt1txYC2f5D22pDgXbXsTSlr3cEd7imvv5lmMw8xONke37aRAmkoxvpv79AFydFKProw41kzffXIqsW0GJYBGjrKU92Ylikg7OORAx1O1BB5bbE5mdIQz39hFDFsymMg1lePElxI2IWidMtZc59t4Z4drJQ6QSdjjA/yOFnrS7pOyKcPsQvdNH3cDY1kS9yjw4cd/aN86QIEH25AqKk
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:51:19.6416 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c486b63a-8a19-4366-5790-08df56cd0d11
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF00000523.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8800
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark, 

On 12/10/26 15:29, Mark Brown wrote:
> Hi all,
>
> Today's linux-next merge of the drm-tip tree got conflicts in:
>
>   drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
>   drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_test.c
>
> between commit:
>
>   500905638f35e ("Merge tag 'drm-rust-next-2026-12-08' of https://gitlab.freedesktop.org/drm/rust/kernel into drm-next")
>
> from the drm tree and commit:
>
>   35501a67cc239 ("drm/stm: select REGMAP_MMIO")
>
> from the drm-tip tree.  This went wose than I'd hoped, I think I might
> merge drm-tip before drm tomorrow, that seems more likely to DTRT.

I'm truly sorry for this trouble.
I don't recall having merge conflict when I push onto drm-misc-fixes earlier
this week, which is odd considering your conflict.

If there anything that I can do to help ?

>
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

I absolutely agree with this, if there was the smallest conflict I would have
notified the corresponding maintainer.

Sorry again, 
Best regards, 
Raphaël
>
> diff --combined drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
> index bce1ff1d00a47,1410476da4b77..0000000000000
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
> @@@ -119,20 -119,79 +119,20 @@@ int get_brightness_range(const struct a
>   }
>   EXPORT_IF_KUNIT(get_brightness_range);
>   
>  -/* Rescale userspace [0..max] to the firmware curve's [0..255]. */
>  -static inline u32 scale_input_to_fw(int max, u64 input)
>  -{
>  -	return DIV_ROUND_CLOSEST_ULL(input * AMDGPU_MAX_BL_LEVEL, max);
>  -}
>  -
>  -/* Rescale from [0..AMDGPU_MAX_BL_LEVEL] to [0..max] */
>  -static inline u32 scale_fw_to_input(int max, u64 input)
>  -{
>  -	return DIV_ROUND_CLOSEST_ULL(input * max, AMDGPU_MAX_BL_LEVEL);
>  -}
>  -
>  -static u32 backlight_signal_to_luminance(const struct amdgpu_dm_backlight_caps *caps,
>  -					 u32 signal)
>  -{
>  -	u32 lower_signal, upper_signal;
>  -	u32 lower_lum, upper_lum;
>  -	int i;
>  -
>  -	if (!caps->data_points)
>  -		return DIV_ROUND_CLOSEST(signal * 100, AMDGPU_MAX_BL_LEVEL);
>  -
>  -	if (signal < caps->luminance_data[0].input_signal) {
>  -		lower_signal = 0;
>  -		lower_lum = 0;
>  -		upper_signal = caps->luminance_data[0].input_signal;
>  -		upper_lum = caps->luminance_data[0].luminance;
>  -	} else if (signal >=
>  -		   caps->luminance_data[caps->data_points - 1].input_signal) {
>  -		lower_signal = caps->luminance_data[caps->data_points - 1].input_signal;
>  -		lower_lum = caps->luminance_data[caps->data_points - 1].luminance;
>  -		upper_signal = caps->max_input_signal;
>  -		upper_lum = 100;
>  -	} else {
>  -		for (i = 1;
>  -		     i < caps->data_points &&
>  -		     signal > caps->luminance_data[i].input_signal;
>  -		     i++)
>  -			;
>  -
>  -		lower_signal = caps->luminance_data[i - 1].input_signal;
>  -		upper_signal = caps->luminance_data[i].input_signal;
>  -		lower_lum = caps->luminance_data[i - 1].luminance;
>  -		upper_lum = caps->luminance_data[i].luminance;
>  -	}
>  -
>  -	if (upper_signal == lower_signal)
>  -		return upper_lum;
>  -
>  -	return lower_lum + DIV_ROUND_CLOSEST((upper_lum - lower_lum) *
>  -					     (signal - lower_signal),
>  -					     upper_signal - lower_signal);
>  -}
>  -
>  +/*
>  + * The power module maps the percentage to nits or, through its LUT built from
>  + * the ATIF curve, to PWM, so pass userspace's [0..max] through linearly.
>  + */
>   STATIC_IFN_KUNIT
>   u32 convert_brightness_to_millipercent(const struct amdgpu_dm_backlight_caps *caps,
>   				       u32 user_brightness)
>   {
>   	unsigned int min, max;
>  -	u32 signal, luminance;
>   
>   	if (!get_brightness_range(caps, &min, &max))
>  -		return DIV_ROUND_CLOSEST_ULL((u64)user_brightness * 100000,
>  -					     MAX_BACKLIGHT_LEVEL);
>  +		max = MAX_BACKLIGHT_LEVEL;
>   
>  -	user_brightness = clamp(user_brightness, min, max);
>  -	if (amdgpu_dc_debug_mask & DC_DISABLE_CUSTOM_BRIGHTNESS_CURVE)
>  -		return DIV_ROUND_CLOSEST_ULL((u64)user_brightness * 100000, max);
>  -
>  -	signal = scale_input_to_fw(max, user_brightness);
>  -	luminance = backlight_signal_to_luminance(caps, signal);
>  -
>  -	return min_t(u32, luminance * 1000, 100000);
>  +	return DIV_ROUND_CLOSEST_ULL((u64)min(user_brightness, max) * 100000, max);
>   }
>   EXPORT_IF_KUNIT(convert_brightness_to_millipercent);
>   
> diff --combined drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_test.c
> index dcbfbca607f1f,1feb82d85722c..0000000000000
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_test.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_test.c
> @@@ -1335,29 -1335,6 +1335,29 @@@ static void dm_test_brightness_to_milli
>   	KUNIT_EXPECT_EQ(test, convert_brightness_to_millipercent(NULL, 32768), 50001U);
>   }
>   
>  +/**
>  + * dm_test_brightness_to_millipercent_aux - Test AUX brightness to millipercent
>  + * @test: The KUnit test context
>  + *
>  + * Over AUX the user level runs over 0..1000 * aux_max_input_signal and maps
>  + * linearly to 0..100%, with no curve even when ATIF gives one
>  + */
>  +static void dm_test_brightness_to_millipercent_aux(struct kunit *test)
>  +{
>  +	struct amdgpu_dm_backlight_caps caps = {};
>  +
>  +	caps.aux_support = true;
>  +	caps.aux_min_input_signal = 1;
>  +	caps.aux_max_input_signal = 512;
>  +	caps.data_points = 1;
>  +	caps.luminance_data[0].input_signal = 128;
>  +	caps.luminance_data[0].luminance = 10;
>  +
>  +	KUNIT_EXPECT_EQ(test, convert_brightness_to_millipercent(&caps, 0), 0U);
>  +	KUNIT_EXPECT_EQ(test, convert_brightness_to_millipercent(&caps, 256000), 50000U);
>  +	KUNIT_EXPECT_EQ(test, convert_brightness_to_millipercent(&caps, 512000), 100000U);
>  +}
>  +
>   /**
>    * dm_test_millipercent_to_user_pwm - Test PWM millipercent back to brightness
>    * @test: The KUnit test context
> @@@ -1962,7 -1939,6 +1962,7 @@@ static struct kunit_case dm_backlight_t
>   	KUNIT_CASE(dm_test_brightness_to_user_midpoint_pwm),
>   	/* convert_brightness_to_millipercent / convert_millipercent_to_user */
>   	KUNIT_CASE(dm_test_brightness_to_millipercent_pwm),
>  +	KUNIT_CASE(dm_test_brightness_to_millipercent_aux),
>   	KUNIT_CASE(dm_test_millipercent_to_user_pwm),
>   	KUNIT_CASE(dm_test_brightness_to_user_above_max),
>   	KUNIT_CASE(dm_test_brightness_range_zero_signals),

