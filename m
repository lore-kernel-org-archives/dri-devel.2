Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DCDA606A695
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 07:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=MOKCTagT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06E6A10E224;
	Tue, 29 Dec 2026 07:44:49 +0000 (UTC)
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazon11010000.outbound.protection.outlook.com [52.101.84.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C887410E224
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 07:44:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aMEa5OCeQO8VR4igDVF5EwnvblQQN8nV3Ym0fTcXUFQrkUioKeFZYBMyL/VBzCLhJQEH92G3DAphbw8f2/LVKBM1pZBxVWglOSYv9tUZicI+y4Aq3QJo7O/RCTKrdm1UgecixGfbrw1uLgrvAHcROYkwH5rlR44VsF4S1tbssQjVpCJqL7PTaCbeAzR5lxcPvgHzVIORR1knR6gUqkGOD9j8wqoeohJulO600BrhP3Et3qLt+rEBu5VGtnIRxnv361L4JcDOfMf8bOOcdBXPJe/M2bdjhV63/lPWf3ZySaPGQM9h4vWGPA5VbP4z18i0H5SvCcpqeoOkft8KsnSx1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mK0RFGjczSD9HsK0Zn7IG5ed4l4oFKWhVtFephRhVBY=;
 b=pT8+YW8Fc1r2t0jIct4BhJPDRvKONzG62tGE043JCeGCNoRrlcj5HczwcKiNQu2MmsCMDD8M81wA8RTYMco5QKgenbKc8TCmkJ/k6206Sten9vCTkhODjTbEOGBTkWhZjg2PcqR5qy+Pqftw4qYAE42fa7fYRdOvN5IywgeofbsFezNdi12GVCR507/JsC4aG1wGFN4uz5z3ro3Af3whmFf556JwZDLhU+tsQCG8Z22TDOVyqoQK1Dq6BJTXb0PWvGfqDLekq7Dqixza9k5gm7ej2tbrBH7tNOu3pzhPqttrdynq5I8h8fz5fzdnZe7b0H3CTKdCQSalgViIHkLg4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mK0RFGjczSD9HsK0Zn7IG5ed4l4oFKWhVtFephRhVBY=;
 b=MOKCTagT3Pt6Spjud5wZd7IcZv16I0OEEO/nHV/1j3MiEug5ikG9YpfxJCU/AetICk8Q0XVGdcg0GDJY0LP/UBBuRtYdhqiVsX0G0c2iS5KaWuI3m8AMdricqPZ/v/NAs7IYpW1CQVSv2HOu5HxDthOFdHojQzezh0HIyjiRnbG4MuVvF+cyWhCHhNMQKdTjPdk9qG4QhasuP2keH0sMWV0URUgxBvYrpQ8vuHn0wb3xXNPL7Oh2Qx7EVMRbLHrM/ZYJ2rh0GUqyu7pBe+SA+B4VrhHZ4rp2ptH7r3OGcSCPmhEDy8pGRQBRLIMztc90kF7gViVGWM2zRffzfXFTLA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from MI9PR04MB350878.eurprd04.prod.outlook.com (2603:10a6:290:c0::7)
 by AM9PR04MB8569.eurprd04.prod.outlook.com with HTTP via P2P;
 Tue, 29 Dec 2026 07:44:39 +0000
Received: from MI9PR04MB350878.eurprd04.prod.outlook.com
 ([fe80::8537:1cdd:6c49:6151]) by MI9PR04MB350878.eurprd04.prod.outlook.com
 ([fe80::8537:1cdd:6c49:6151%4]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 07:44:39 +0000
Date: Tue, 29 Dec 2026 15:46:31 +0800
From: Liu Ying <victor.liu@nxp.com>
To: Chen-Yu Tsai <wenst@chromium.org>
Cc: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>,
 Lucas Stach <l.stach@pengutronix.de>,
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej@kernel.org>,
 Samuel Holland <samuel@sholland.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-sunxi@lists.linux.dev, imx@lists.linux.dev,
 dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH RFT v4 4/5] drm/imx/dc: plane: Switch to
 drm_fb_dma_get_gem_clipped_addr()
Message-ID: <azNlV1Kxm8gjUnhu@raspi>
References: <20261126071314.253890-1-wenst@chromium.org>
 <20261126071314.253890-5-wenst@chromium.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126071314.253890-5-wenst@chromium.org>
X-ClientProxiedBy: SG2P153CA0004.APCP153.PROD.OUTLOOK.COM (2603:1096::14) To
 MI9PR04MB350878.eurprd04.prod.outlook.com (2603:10a6:290:c0::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI9PR04MB350878:EE_|AM9PR04MB8569:EE_
X-MS-PublicTrafficType: Email
client-request-id: 778d577e-110c-4c64-b575-8b8a17333f3a
request-id: 8f8e13c4-1cfc-4e9f-d8e4-08df657f97e9
X-MS-Office365-Filtering-Correlation-Id: 8f8e13c4-1cfc-4e9f-d8e4-08df657f97e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|7416014|366016|376014|1800799024|19092799006|11063799006|4143699003|56012099006|6133799003|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261009221227099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: TY7by1NxxSWcs9mMMWQKlycA5XbE0s/MeQJbIpQbndCM1818Qa8rvFZiF7NLMrCMDKkwDJ4Ruv6K3dlgYCPYvg5ea0DH5LXTrVxIlDVw7emH1hHXsrmRVWmPYrg+pxqIUVXY0bXHrfnMIDT8LYNWkX4kgfXqlOc9i1AYV95nCjPRb3xVItsfomrONSACM3s95qZIplrzXPCYTRh57U5N7d1ARXOSwMYCbn2DC0gJuhubGaMUTgZJKmW54NG3t5y8gkUZzYXbo4zdrDqQlKImMB2/8u7EibU41prR55EATwciJawPvw97U8oSG06YqFQaizoYnbWl3YL+J0zJ/FfC701x8Tx71CGrHSo57HmeRGrWfyTt1uBGJ0wU1tWLnFkbzV5/7kcNWISvd30AQoL3qQ4KCVKhQDIDiNdGWJkpm6mcSULbZQUXJUTVZVUfEPpJJbnmpD7uTJHHUP5gJ89cN1lAM7OFvDCzdfqaJEzfMJBCz8efyz8GMFscgvnfmGxfrEm1Vtytjpj9BO37p5VGr2IunP5enofJZ0tsLxFjFAnyA/CvlwrMZTn99ZkDKbI4/LDYR8SoaXwDfxNSJzsG9zAdVXkW2Kdflk1QY2bwObsbjV2zThCpDe7MFJkwPhAyxWIgoCxPpwoiQdhFLyuK0mndiIEKKjdE2FDnstuKT/4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(7416014)(366016)(376014)(1800799024)(19092799006)(11063799006)(4143699003)(56012099006)(6133799003)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261009221227099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fnwb6Fi4CB0g3e/prmEUiVqZ6UZ0s7QIAJphEe/jGCjjo9Ng92XzNAlV7m4S?=
 =?us-ascii?Q?bL8j3czeLXG+/LmzQlJFThd4HVrLcmzuWfTpKNHKZCnfPwgbvqNlw6w+0tXN?=
 =?us-ascii?Q?8Kyh2+PF2zDPDRBtPihJTuG5K8XSo+g//iKtzOkwSRIoBMH/SU55auOUYI00?=
 =?us-ascii?Q?K+47puXT7TOL0To7TcifXcIevvpinfBNRB3y0D9DQqa03NYLJDGs0WCKwoVT?=
 =?us-ascii?Q?fb5T225RpWXibcns+JKTMC1LEZOg3ZoBHtQ6VBd9ay9dXvU/OAROX1Vmpweo?=
 =?us-ascii?Q?S2icydh8Jt7ne5qjVwr03XIiTYjS4xioeT1OLWLqoQJ29ud6aLBWuLkUe5JG?=
 =?us-ascii?Q?5OkTmPJ/788fmMPzDLtsTbgW3DLrrsrlF6EtLoTOE44HBsTJ2+t33poaEnSx?=
 =?us-ascii?Q?MG1WH17ycs8k/C9J7ByN7RGW3xuicN78GJpt/e5LByUKTdJAhyw4eguX3TLJ?=
 =?us-ascii?Q?g3Z6hQdr3RwlBf7P6T26tFciiIE8ncoPu9bZSZ/0bsr/uQ5BPxxqTPdtTGp7?=
 =?us-ascii?Q?Tp6OzRFAg9gTqQTqWLtm7eMfT0VtxSpO/EX+64maFHxgSQfizoxO9H2AnMXx?=
 =?us-ascii?Q?hYTYDx7p+ijA7nYlAKjIKp6zbak3jdWrVyKtmaAK8S7SwOl/ao3+0iEEJLJ4?=
 =?us-ascii?Q?8smRp9UNcCBu3+effgisXHDH7Xi+0SZXu9LQDeoiNcUjXUJ8NUM5NOmJWT+8?=
 =?us-ascii?Q?4al5zTLxr782EgaijMv8mcV2JgiQjCqqo/wHmjd/pjO82RnESZ9+lzc0DwdZ?=
 =?us-ascii?Q?Lx3IescONIembTEkkyBaskmppDzcv9LbpFAcsbLgkKsRKP8NHkB6gNKloYwA?=
 =?us-ascii?Q?5a5Z4m8nFxhsk2zepIe0ctgMJiIcXuW1GUQxHCr7H+SUyyadW3oXg0G6vEfv?=
 =?us-ascii?Q?LMaUP4YBUUzovZWtGmGw7eWbR0Cqorp6eFvo8F367UWZfowVQUeA2iNjgAhy?=
 =?us-ascii?Q?6q4rUnnBmWV8wAvf2BelekhdC2GzvVFwIhJGUI+PDM0h9tVYK/Qq04IrK4yr?=
 =?us-ascii?Q?7V24HLYvLe5RjjYh679HqswxEQCWfnvO/ql6Ebp7DEHjWXbCFbKyrSmEZa3D?=
 =?us-ascii?Q?i6iuPsys8UePxHwSl5t6kLxkbOhwry3f++qz3ASKdCc7Fqq8BoJs5Mamv2pH?=
 =?us-ascii?Q?qau5WU640Yrar1lZ0Vim939SdV8WPZJCmxOmgGEtTg7BtBkeQLW6w+0dJEm4?=
 =?us-ascii?Q?Df67Yz2W1PZHJfxGffk1lEFC1v5tcAWlvNS7Ql6PLm27GF0a8E6Fwdd+JP4R?=
 =?us-ascii?Q?pdp7SdSTOmuoE2m0pucsLgj+G4htNi3O/W9tIpMN3uFwX57pNdwadCvmzq5l?=
 =?us-ascii?Q?7t9NQMqtoVCg5C0NuqN1bq+1iGez3VMjlDLsUYVajuY+DmxNEZq88nS7sJvX?=
 =?us-ascii?Q?z+r9CO6TAzs/tLfI8Xbly9GpAwTKsX9t/v1l6EP07hmVv9dgzorOD4pSfCnM?=
 =?us-ascii?Q?KA98uU664OG4Z7od3KkYHB5wTk5EnQeMQuZtbE799vI0G+PTnNkJcJNgHX02?=
 =?us-ascii?Q?SAFmQ53PKnG9fwLfdVgJaBQ2MA+8XWQVn1bCDtdI3fyXRzbSyhp5CssoNI/q?=
 =?us-ascii?Q?2CqOpkL6JsyPQ15xaSrk0g310qeCHvmXIU+2k1yhRLGT3KedpfyATe1FmVAm?=
 =?us-ascii?Q?YjtfMxNyuwqpmxVo73iKy+/mQs/E0W09+TcLU7SHNwr7GIy/rXQ/E5bc+4yu?=
 =?us-ascii?Q?o7PdVG1ErNeIyoj6MNdRJ2e9y0FrHmnCZNOkIpmOrV1Nik3DLAeF9Aa+nuDT?=
 =?us-ascii?Q?/iFAna9kYg=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f8e13c4-1cfc-4e9f-d8e4-08df657f97e9
X-MS-Exchange-CrossTenant-AuthSource: MI9PR04MB350878.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 07:44:39.4552 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xlHOC6uIjTOlES3W0c/9bfuH0Gg/5rNyjTUsDnpOyTKqqTi0zgVcAcocqAUkRlYO3L1F/rWOdEcCYfbj4tsM9A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8569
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 03:12:52PM +0800, Chen-Yu Tsai wrote:
> The hardware is programmed with clipped source and destination dimensions,
> but the framebuffer address is calculated using drm_fb_dma_get_gem_addr(),
> which uses the full source dimensions. This will not match the source
> offset if the top and/or left sides are clipped.
> 
> Switch to the new drm_fb_dma_get_gem_clipped_addr(), which provides the
> buffer address starting at the clipped boundary.
> 
> Fixes: 711a3b878366 ("drm/imx: Add i.MX8qxp Display Controller KMS")
> Cc: <stable@vger.kernel.org> # Needs drm_fb_dma_get_gem_clipped_addr()
> Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> ---
>  drivers/gpu/drm/imx/dc/dc-plane.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

Tested-by: Liu Ying <victor.liu@nxp.com>
Reviewed-by: Liu Ying <victor.liu@nxp.com>

Thanks.

-- 
Regards,
Liu Ying
