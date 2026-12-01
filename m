Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A89606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fcHRY8VQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E802B10E4F5;
	Tue,  1 Dec 2026 09:07:49 +0000 (UTC)
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazon11013016.outbound.protection.outlook.com [52.101.72.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A26AA10E90E
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 09:07:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BI6SRFwKoBpvIfK8qyUQ0JV9kiHK0O2iSx4tMDwzCkW6sU3YdkiktTcrV6PizALkVwioX8Ph/ssxVeiRBt2GkM+YpePXnrevHPAOkfcMLd19TNlXiHIi8/5HF/gR81htUjjhkl656TsGTIBDa6ehisgVXj7tG1ViPAuAIGbSu9lqyWsgHBvfckKcjUYn+cIIWW7KDz3Cm1Cg7zzx/jLrSmxuudMmKz1l8nV1A3dmBJgF4BeycWkoT7cZeZ2sfeyX13pGvjq3H2EWGYe2mQNF4fuvvhncUmGiHRO3TnLuq2buOKCNTvXRVfBhhBoZYaYm3ICeCQeHtNhFYMnLDJtbmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bzqakWhOjhTCYVd2Qi7XdlsBI02FXcofW9FNYCW46x0=;
 b=Z8GroOheyUaM6QHmkxIYCENeYMQpSJW2gjc5wXFGYDExwUCo1i9G2fDqO/YhbZr9FeIlMaHCi6Et3/5gv85ZqFpzs7BXvpG3qm9WdzP1rNNHcO7TgncWWSHJkFnvVU2E4hehF+HJhDRXcA4YgtQ2VuM2P9iowdX+//0HmekVgSdhoOtF2P/zTE7WEkL7qyMaLhuDn6t2B4YDPQnxoLXXF6AYmUBy1uecYq38qj8yrtf8kYekauFJp9UdgF2a3aGlIylrvZ9sXi4UpeWSdiY/oAGLbfYlxTJfp3OZbJAyphO8+TWKMVDwKzdIf71bcw15fuIdAPD6W3WI1jq750JMCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=amarulasolutions.com
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bzqakWhOjhTCYVd2Qi7XdlsBI02FXcofW9FNYCW46x0=;
 b=fcHRY8VQwJVlgArGxu2QCltlpqHdKA+VWBjOvRP1EHNEDNuff0XAPxoDw7Dh0N/gUyC57kbYhUgFU4hh8o1X6LgHWpWF22WUVz6w19OvFodszT6jPKVXTljXPnWjnR9KjIWfpXnnAxiNCgywCD1i5lV6wF4TsbVpsfjxDoh4uP6baee86r/l9JjmzJuyx8EnwMbFXpZH47PLQM0XmsmpciOuqeGvOgpDYsaw6eGdLW5L6NqWOO5iQZf1mzcjrJqV21Y5zZiR/6OGbhAl67cT2R4E2Qq1NmCIPaT07d3IIJssFnKHAMGwuVV98fpQwUfIzVGvESt8dtDNZJrcJQ0eCw==
Received: from DU6P191CA0005.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:540::18)
 by DU0PR10MB5725.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:310::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 09:07:39 +0000
Received: from MAD0EPF000008AB.eurprd04.prod.outlook.com
 (2603:10a6:10:540:cafe::5f) by DU6P191CA0005.outlook.office365.com
 (2603:10a6:10:540::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 09:07:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008AB.mail.protection.outlook.com (10.167.241.183) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 09:07:38 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 10:08:50 +0100
Received: from [10.48.87.178] (10.48.87.178) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 10:07:30 +0100
Message-ID: <943381b1-d8b7-4eed-befc-a4b93fcd3622@foss.st.com>
Date: Tue, 1 Dec 2026 10:07:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Yannick FERTRE <yannick.fertre@foss.st.com>
Subject: Re: [PATCH] drm/stm: ltdc: create blend mode property
To: Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>, Dario Binacchi
 <dario.binacchi@amarulasolutions.com>, Philippe Cornu
 <philippe.cornu@foss.st.com>
CC: <michael@amarulasolutions.com>, <linux-amarula@amarulasolutions.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Daniel Stone
 <daniels@collabora.com>, David Airlie <airlied@gmail.com>, Leandro Ribeiro
 <leandro.ribeiro@collabora.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Coquelin
 <mcoquelin.stm32@gmail.com>, Maxime Ripard <mripard@kernel.org>, "Pekka
 Paalanen" <pekka.paalanen@collabora.com>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>, <dri-devel@lists.freedesktop.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
 <linux-stm32@st-md-mailman.stormreply.com>
References: <20261028131823.2649142-1-dario.binacchi@amarulasolutions.com>
 <5dd92812-f44c-47aa-a8e5-94b0c1fd018a@foss.st.com>
Content-Language: en-US
In-Reply-To: <5dd92812-f44c-47aa-a8e5-94b0c1fd018a@foss.st.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008AB:EE_|DU0PR10MB5725:EE_
X-MS-Office365-Filtering-Correlation-Id: e8bde30f-f7da-4391-e372-08df4f8a8c0f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|376014|7416014|1800799024|4143699003|6133799003|22082099003|18002099003|10067099003|56012099006|11063799006|261026140227099003|261028144727099003|261021135927099003|261021121427099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: ImIdfVcllONQV8iZeJ0RZxtcoOjrgRlNoVJgdT6pGOH4ftdrWNQ5EZo8GECM0fBgg+bCf8ktrMk4AgfKCO2UP68c8ZK8tx/7+6wseRi2qzoQZlw/EyBLsIa1yCJDoMnzZXhGk2unzynQI57zMrOv8wb+IsmmsqrfAib38byDFRKWU8H5FmxFZdz8Supfji2Uu82tumDKny2T/FT6ERjeBZnSoTwKWzVtUj3fmKOgik9e2wIRWn8sxs9kidmBLr+oCKFktNLF+v2hvrolPkNo4JaTGJBExrvubsOd4zH6AlXr1oHj5p39Puzw20J4+MbZjaDC6b4EL4vMtiylKD5X82NznyZkqwjbCz3dDHYOdO98/5IfT3BL6uwhSKjqtwmXXfQvA2dtmVMbl1Yw1akXvbPzfeYUNJTxLHVIvU9vSBY5bQPo+/RsFu0SsRqhBxX843p7D7zmYQZ32yYxc47g0mGUzYNSW5ogSQoHdzIUo1vEbLGeZU4X6OBKSZPnRtlKvw46MxeVQ0VEyPlNYHHlphoPaAoRemIeSi37Po2Quc0bxNFzOvIQPHQhpietJtFlp9uN4TM7n0E3BjHq5QypMPSoLGprkwYlaZONHISxY4A4gw4IQa+4/qB7YVw9FQWSI8MF8ZgP6hotMQZQpePJQAfbxiwO29Cv3cJUSgrafsp2C0ejLq/Xkee+OJNorjsnbU/aSejQ10N5ytfBRHViJg==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(376014)(7416014)(1800799024)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(11063799006)(261026140227099003)(261028144727099003)(261021135927099003)(261021121427099003)(261022105027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3aYIsM6cWv0Pcf3bTB76LHJ3U02pEX6cJt+UC3RTLe9ULgx3elwXR4DIwIc0vq03fD2DHZNtRVUPblv7XP9GtmuOsIa3MKmP2QbZJFeiRGVHbRlD6gUzwMh9/mVQc6lVASHhPO6vSTc727WMriQHJOsWlLtJFFN4q7i0ZjMBqxdr0za1d3LtWNqPkVNDBd8sass/mXXZtwFc8d+AztWU7XhTAUdQwJYPReRb18HesTz1/R4lwtAwPbwlGSGF07AOyCoHq4Nf+w5f8teHPs/b2lF2YBUcsOPm60moQf/ngWVADbPxoW2OTfFRmSQYfX/8PlBnFUg6YxT8SKEKut9U3cESWHTkJFMtdZfWjSlHT1stog49k6mE/vlHDuTzfj3lAKemgn9YeM+Uzi2jKSPghJTjwznvMJf4uiEddAaABwWYVMOHZEvukaQnhL/snyk/
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:07:38.2630 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e8bde30f-f7da-4391-e372-08df4f8a8c0f
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008AB.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB5725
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dario,

thanks for this patch.

Acked-by: Yannick Fertre <yannick.fertre@foss.st.com>
Tested-by: Yannick Fertre <yannick.fertre@foss.st.com>

Best regards

On 11/20/26 12:27, Raphael Gallais-Pou wrote:
> On 10/28/26 14:18, Dario Binacchi wrote:
>> After commit 860e748bddcc ("drm: ensure blend mode supported if pixel
>> format with alpha exposed") we get warnings at boot:
>>
>> stm32-display 48010000.display-controller: [drm] [PLANE:37:plane-0] pixel format with alpha exposed but blend mode not setup. Please fix.
>>
>> The LTDC blends the pixel formats with alpha by straight alpha, the
>> only mode implemented in the driver. Create the blend mode property
>> with DRM_MODE_BLEND_COVERAGE only.
>>
>> Fixes: 860e748bddcc ("drm: ensure blend mode supported if pixel format with alpha exposed")
>> Signed-off-by: Dario Binacchi<dario.binacchi@amarulasolutions.com>
>>
>> ---
>>
> Hi Dario,
>
> Reviewed-by: Raphaël Gallais-Pou<raphael.gallais-pou@foss.st.com>
>
> Best regards,
> Raphaël
