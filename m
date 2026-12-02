Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77D2606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Gdv2tV4F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3198C10FF29;
	Wed,  2 Dec 2026 08:12:33 +0000 (UTC)
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazon11011008.outbound.protection.outlook.com [52.101.70.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83F0C10E448
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 08:12:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dUuV546wVPPWtCyaBBAn8oKMIZlhR/Gk1a8U+qlIu0Q/W2+GCVuWuPF0v0iAjqQOYdQV5MKbRt+7kqtqpTkWbs61+24L10AaPNTMG4XTjPrzRBc+KM/SaVkEWG4TLX2RI7OJsMsKyH91zHt9QnxjM10Q6L2+jyG+AO/6pY0C59LNzRyfv0Mcu9QbeCYL136g8TQgk6LNwZk0Y0OSSSCmw0ZD7rxxEcv3aAbwIwgb4wn6qn/C6l9liTPGCDjq8ObkVcqRX2bNQa6dlr58ZDFJOyEWN2mfovKyXkF1XkfjK4hh0fNvBo2IPy3ytBQgR6QYVeeOwKL+Tofm6xTAYLEeQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TsdixeiYwWtnodo40yzgoPCCWEF6ooT3zzBa111Ledw=;
 b=awO5ESIfS+zloE04WsaQPnwMCLKHbeAwPksDkVYN0AFd8x5FqQvgtvi2mhe6nvZbtp37oHGK/OtWXvhEZ7VsdJ+/j08EVz7pqIqXrFYJQy7sg9BujnTIyZUbvD7GyMxi+WdFtp7kczTNSiAYsPj/QfMVyF48YjqJHfpmhj1/3RffbNAwkrGbrqf2AhWHFI81S6IG9Vn/xedkDJIbtUOLkdEglikbl0cMES1wkcOmnI+p5MnERBqMmD9g1TCh/LARUUp1HC3Vm+828ZePJKw8vQ5UX0Da9eDniSdCM0T4bgvJDv3otoPhw2RP5/B66yBzAQtqQ/67l0sxkxqI/A8+2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=163.com smtp.mailfrom=foss.st.com; dmarc=fail
 (p=none sp=none pct=100) action=none header.from=foss.st.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TsdixeiYwWtnodo40yzgoPCCWEF6ooT3zzBa111Ledw=;
 b=Gdv2tV4FL8XHV5CjvkTCZQv7eRTP9OmhYzedFta5wy6r1/xax5pM0S+wz/bVfg1gE8FrV53Dmxxm9rAjg3VjmZbVRiJK379y9oJDxwMGdplHfOOxYlOhSZ+sluJiYTn5LNjQAfttYGvK+8hzzzdcvBXxkd7zsWC5K8iE5p5BECfAmLsfDCf3PnSTRO6wA0hKQfvHLhrcCH0dIguS4JfXbv8uUgeRIpxi+OVJeZO41nV0MImNKZ/rKQ7ku77XBm6pQd2ygVRkrhVfFmPxpYB49P1qNjhXpELONDmojx3fnouxRTdWWFNoM8YQ+HZPv0vbATDsrpIXkWvCUo9hIM8J+Q==
Received: from FR3P281CA0085.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:1f::22)
 by AS8PR10MB6628.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:562::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.4; Wed, 2 Dec 2026
 08:12:16 +0000
Received: from ZR1PEPF0000E463.eurprd04.prod.outlook.com
 (2603:10a6:d10:1f:cafe::a9) by FR3P281CA0085.outlook.office365.com
 (2603:10a6:d10:1f::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 08:12:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 ZR1PEPF0000E463.mail.protection.outlook.com (10.167.241.56) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 08:12:15 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 09:13:22 +0100
Received: from [10.48.87.178] (10.48.87.178) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 09:12:14 +0100
Message-ID: <deaa271f-5917-4905-be43-27943355ab50@foss.st.com>
Date: Wed, 2 Dec 2026 09:12:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/stm: select REGMAP_MMIO
To: Pengpeng Hou <hppiscas@163.com>
CC: <raphael.gallais-pou@foss.st.com>, <philippe.cornu@foss.st.com>,
 <maarten.lankhorst@linux.intel.com>, <mripard@kernel.org>,
 <tzimmermann@suse.de>, <airlied@gmail.com>, <simona@ffwll.ch>,
 <mcoquelin.stm32@gmail.com>, <alexandre.torgue@foss.st.com>,
 <dri-devel@lists.freedesktop.org>,
 <linux-stm32@st-md-mailman.stormreply.com>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20261130130601.79220-1-hppiscas@163.com>
Content-Language: en-US
From: Yannick FERTRE <yannick.fertre@foss.st.com>
In-Reply-To: <20261130130601.79220-1-hppiscas@163.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E463:EE_|AS8PR10MB6628:EE_
X-MS-Office365-Filtering-Correlation-Id: 5bee8230-64ba-42e7-3bdf-08df504bfa31
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|7416014|376014|1800799024|82310400026|56012099006|10067099003|261026121527099003|261022105027099003|261021135927099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261009221727099003|261009221227099003|261009220027099003|261009223027099003|261009223327099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: MgsbQ2TyZhH08kLqkYWQbXtn49VqQk7paleY3lKd+5oP/aDauLNY3BgWYvbqP++dB2xEtUXBh2hxgdek/WH5RSHYW1ituysdKbCq6qIelV6mwUXxEtPHIUUDRBG5iVQgosgD64izpZw284kX8Rl4b/bwO2iG69OvHmnXCEV8AdYWp7xmdVkxzPSbxaA2cQvTdLo45I7hxlXp80nPag4ceD5e9RB9N1RnJM0WL7hLkbRohV7bdl9DgVBAOi5yLo/1NN22qcf+JoUcNAU6DELH77JsFwefRrrx3EfzlkpXbKmLt2tpaZwsJuw2Jl9bGDQ9jITEHAGOTq9Khb5lnO0yjc2V3T6Cuol7nPRMV51QXGF9u8wg7y7i5q9Vw1im5gNNy5oNRfx8TdkVwCGk6tzOcNfYoplbSpUkQXjMPZ0rHrf8KZWRn8hvDgTmvVN3DmO4m1VxFqH/FsOoX0M5YnavYTsfeJy42Mqckg4snqGjpL6M86jkB5rV41fHJfm1p0vcSU8CkJQWRFhUhxVGkIIlLfTKrro4/T6Kdgefffc1XQjDUFPzSE/BkXCYWbOdfKFqSgEgtKTyTALiDeY9rj5CTbjolbXvEeSp9WMc3hPi6vg+8GakRqtL7vO17sqf/faWfN2lkeMK8CGvKhgpcw9DkigdEHX+Is/G1f4aynYiaN/UjdLnny9Df8xnQHsKn47IoCn4IQ8W2SK3rdItuis0/A==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(7416014)(376014)(1800799024)(82310400026)(56012099006)(10067099003)(261026121527099003)(261022105027099003)(261021135927099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009221727099003)(261009221227099003)(261009220027099003)(261009223027099003)(261009223327099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hk4WEmIDA+zSe81mrZIyTlB2aKSNJJz1h431DAUq+u4SxH7bnJ3PgJlLEyvHD8FyVWJ+JOtQwzJBSFf+aXj8Agq0Q5e138uHqBHIoY94VZ6d6VhaDw305rAIhuCbatJts86f7ymh+PKzi5g2PIZNq51wbLC5jU7HnX/5SR9GuKb57rzrGSMTIfNmgm589JVQtduEkynfp490A8t2YavjYrtD7l2ydD9RqiMua8GN0mFnkjZ4kU86qGJYBP/tc6vnfAg0W/1oC5Z6ebZ7cfWrxAnBcPtc/YRSe65YLZ1HTZh5U4mpQrZNjCVHH2RaP5uhCgkUaB/U5Hq2Kzk9fEHHGALAnIFnIbkciVYZvEeygr5vj/cwBOe1YyLVwObENlbW/SC/E95ZcO99eFFlybEb779vgGjw7IaMsO3xPYy9b43BRP5nJQYS8nI5+k8awenT
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:12:15.9924 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5bee8230-64ba-42e7-3bdf-08df504bfa31
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E463.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB6628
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pengpeng,

thanks for the patch.

Acked-by: Yannick Fertre <yannick.fertre@foss.st.com>
Tested-by: Yannick Fertre <yannick.fertre@foss.st.com>

Best regards

On 11/30/26 14:06, Pengpeng Hou wrote:
> ltdc.c initializes an MMIO regmap using devm_regmap_init_mmio(), but
> DRM_STM does not select REGMAP_MMIO. The driver can therefore be
> enabled without the required register-transport implementation and
> fail to build.
>
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>
> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: 734c26450aef ("drm/stm: ltdc: switch to regmap")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> AI assistance: gpt 5 (patch preparation and review).
>
>   drivers/gpu/drm/stm/Kconfig | 1 +
>   1 file changed, 1 insertion(+)
>
> diff --git a/drivers/gpu/drm/stm/Kconfig b/drivers/gpu/drm/stm/Kconfig
> index 1e3205a..5e08949 100644
> --- a/drivers/gpu/drm/stm/Kconfig
> +++ b/drivers/gpu/drm/stm/Kconfig
> @@ -10,6 +10,7 @@ config DRM_STM
>   	select DRM_PANEL_BRIDGE
>   	select VIDEOMODE_HELPERS
>   	select FB_PROVIDE_GET_FB_UNMAPPED_AREA if FB
> +	select REGMAP_MMIO
>   
>   	help
>   	  Enable support for the on-chip display controller on
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
