Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFAE606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pwBZ+vI2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A90F10FB30;
	Tue,  1 Dec 2026 17:21:23 +0000 (UTC)
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazon11010028.outbound.protection.outlook.com [52.101.69.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0394010E36A
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 17:21:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RAGYMXIsJqnB5f5H4zHEy1cOCYjOgeegB7LF7exIIoCbu/gSr8QIB8/VM6osodUlFsXR/MdowJXp2J4m2BlQAb1eSbi6KbSw39PUdgs8ahDGT7vNk9kFavlYxiEBjIUhKR5cyLYq0EEEoQvYf0V/zWzm4wWdFRCL/wn2CTHYUj9ltyyf4WJkSTG2kI06gVBYOoA+OUOOzvGrd6UTYED7Tu03LlVpf2DdkINhS5Io3WsAxEcDRehr97zu8C+6a+bqoZd0eprnaYtAHNFz7Rjb15FcJHq6QL9YD39sjCTD2TmATdsw3mxvnHe5QwtSysk29F7cnsL9gTlnIpZid10L7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ut2rtnjl+4TqFecGcjhqXZwIRzKL+UHz6C7YD3bxSew=;
 b=ujOgyDHkcn/Y7Z4TwFYbV5T7AggrMxk6jblGdI1x/dMUAY9IDd2nx6RgF9U+L+Dkp1jXCwGsO9d0Dbyms63AiU1xKqatiLQu0sA56BOe8qSxr3tgirmMXXmJmIW1ddACWXILWeYONTnA+eEwQStJopJevFlqIoO4WftqVzHd/p0wmPObucKq89cVg8t3dC27IJTmOC3ihXJSiFwxC24PORRGcjr71BHHHuR4EGt1n7pQU87JQRw2IWAA2jONkYqbU48GHRhGvj5962bEvOU3LUsIPlJdI9sRDuN56E/r1c7CwTF/PkDRJc4COZaYi6SiHw7KFYldJ9yFTfhXk/8bnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ut2rtnjl+4TqFecGcjhqXZwIRzKL+UHz6C7YD3bxSew=;
 b=pwBZ+vI2a/MhpbIkoiaL5rWzbsa84LZbH8iSN+Mk8H1xPfk9Qbv3FPIJVmxdAxEJObYoN3tA4F31ihpU6/sCQk8i4EzFscGSveG5G3ysUZacmAwv9+8re6mbeJ2pcNJS+62pcpCActaKhCI4Ij7JkbAoYbuMB2/2UbUIEBFCTw1elpwrBQsgb/2GE8uvdhBPH0icSSQuXrlbwvrW78flRTjb5SnzXloeN7x5ub8WlENm2wOhWW4VkhKUshs+qZjmxJsoISp/+x/zryh336iwQoXLjbe5UzhXFtwKkVSVlEUchYYwbS8iR8izL2iLNWJgJnc+bv85Xa6TCXGtoDlxfw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI2PR04MB10857.eurprd04.prod.outlook.com (2603:10a6:800:271::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 17:21:08 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 17:21:08 +0000
From: Frank.Li@oss.nxp.com
To: Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Philipp Zabel <p.zabel@pengutronix.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 linux-clk@vger.kernel.org, imx@lists.linux.dev, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org
Subject: Re: (subset) [PATCH v13 0/5] Add support for i.MX94 DCIF
Date: Tue,  1 Dec 2026 12:21:02 -0500
Message-ID: <179614557927.3020310.14804886029922164505.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261120-dcif-upstreaming-v13-0-966ac248773f@oss.nxp.com>
References: <20261120-dcif-upstreaming-v13-0-966ac248773f@oss.nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CPBP307CA0010.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:1::9)
 To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI2PR04MB10857:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b3d5f57-0a6a-4305-937b-08df4fcf7cba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|7416014|376014|1800799024|366016|23010399003|11063799006|261009223027099003|18002099003|22082099003|921020|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info: g6vlDg5VHj5C8Vb4Lu5Pe0u0IyXYlpQCtHFcOudTgm5QV6e1S4Iy8kv1M2ugfuqLINxHIcWKTeVmEyxEPMA1tjldM3bOEo8IKHUSKYvKWiaTr32ULxV+Nh/wCg4rItjXdPEShEsdY1dQfSnK2IsIOz62nmUvrA6jxIc92NUWh3nVWerbG64THWc7k+kiTkrp84E1nipqkCi7yVGJqw8iyHjov2TQkdD55ISQNx+2n0iVxKuWVq6js4mwfsbnqSn0jkgbqkmTtLQe99AAyQDRY9JwhEtyvlCF3UtAznIVUaXH8wHmfEqRngVxV+v99DvMW46iPmHYV3dYZUpbo1k1NIG+uMe4FIGoM1MdXlzm5j34FR6QzYYNyV1e8qJQ54ijrYlmL5Q4Vt4qgiSZ1G4XT2Ypw1wze+MDIbLQnUop601uBuGz99U8eW05MrrLsFuu6VX+T+znLfzbaCe6mHMkApCL2ELkcCbRSHD64kepVHEPtHjuhOD8CY5KPXJXoHfJIOXwbxnapqIjXHoIsp0MIvacAnB0gJ8efwj3psVAPkTUgvjeFx9VFxtxS2kzMRDhyMFwVW57unevrvqlvP2Pvu4HeJd3RRvzlpQYi4ZV1DGY1piT0Zok+/eNtdeRsS/WN9jd6yTkuSAD/z5eGAFZFOJjiXhjGn26JGFchKRIKbyTHc5FC+98u00FVFg3KzozGRudpFeELZHB0JJSserVBg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MI3PR04MB12438.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(921020)(56012099006)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a1dQdWZFVHhvY2haN0s1dGY1QWNyUjZUUFY1T0xkQmUzM3ljV21XMVdXdzdU?=
 =?utf-8?B?ajQ4dnJwcTlwMmxMSGNqVC9TRVVSZlhXNUpsa3BsN1c0UmlQQlpRc1cwQ1Ri?=
 =?utf-8?B?ZDVvdEpjUm9ycGZUNEFXZHRkR2FTRDRrNWNWKzdRdGQyWHdvR3RqTjNMMlp6?=
 =?utf-8?B?Q2tRY3p3NWFLUkFaV3ZGalFSMEY3QjN6UGc2NVR2WGVHT1M1OGRwaG9VNFNl?=
 =?utf-8?B?TFRySE9RYytFZHlSR1lYM2RYdjM0UGJNZzMwaWRhVGFobHcwbFpUTHdYSG92?=
 =?utf-8?B?SHgxRmVnL1RCUTRCWDlWTGFpRXZOVitMV3hDYWZIRHArbWZoOWtGam1JekNo?=
 =?utf-8?B?cCtPLzZyb2V3T3gydVFwelNwVGowT3NmZlp6cEEzQ2xPSzhBVUlNemw3cGk2?=
 =?utf-8?B?aWFSYVpHdDk2bkk2NEs2eUIyTWZIbGdGQkR0eHVLcHBkMGlNTUJmTGZBWTBZ?=
 =?utf-8?B?c2g4RXUyMkJMalF4emh3TWd2cllhK3F6N1FqYXVqdE84OHZpUmxUVlppREk1?=
 =?utf-8?B?cTN6ZjBJL2Vwa3dnTVNJdERGSlZORGExL3ZyVVhSWDBEWGdPSmlrdC9GWTkx?=
 =?utf-8?B?WFQvNjltL2xVM1BIOTR4YUhhMlNSdTR6bFZ4eVkxRTBYNW9YRUVmWG9vYmVp?=
 =?utf-8?B?cGFSTDROaFc5U0tMOU1VSCtVVzlNL0svY21jdDhRYUJSNmJkZHVEbjhGeU8r?=
 =?utf-8?B?SUtDWHdxbWdMWmlMc3Zra0xIdGc2aWIrZEttNU9UaGh0WG42R1J0UGVFV3ZU?=
 =?utf-8?B?U1lnWEVSZGVHVXQ4VGN6SDVOQXlScXB4WGI2QXd6UklKTmdvK09IWndKc0x1?=
 =?utf-8?B?enpJSWgwWXQveWJVYTVoQWV0VTZKeEV4NlJDNmJWSlFWQWYwQ3czRFFreTlu?=
 =?utf-8?B?a09WMUs1T1M2Z1dUdVNXbXgxVVcrTnpBTXA2NW91bDNEYkxLZ3pQMTc5NE5H?=
 =?utf-8?B?bDZjZGEyRlcrT0J0a1lPK2ZUYlpJSTkwN1FQMlJuNzFNa1FxcjUrZURmLzMy?=
 =?utf-8?B?Nk1XRE5udld1N0ZhMTZYY09PdU9UMjNjTjFXWFJWc0xpWldmZzQyRmdSUEtz?=
 =?utf-8?B?U2Q4bEVLS0VZbTF0ZGVHRldkNHBqR0FEd0IyZHR4K2FRZEJxZFRLdmJyK2Ri?=
 =?utf-8?B?WEJCVjNOMyt2Zm1UWkdrc25TMkdYRjRad2F6bjJEckxFVzdVQll4MFM4UWsy?=
 =?utf-8?B?aVpKaktLWmM4MGZ6eGRYYWY0U0JkbmRYYXRzVXMxc0t0ZjhoTzc3R1hJUTJz?=
 =?utf-8?B?SHJ2bWNvWG1wWEhFVFNuSktLOEpkWHpCb09qUUl4cEFEVUs1VUxnc3UxT1RO?=
 =?utf-8?B?cytlQUNWbCtoME5Ydm1Hb2JNYzRaQ3ZWTzB6N3kvWXBGVmFRZVNPcVFQM0t1?=
 =?utf-8?B?RkIzVVlpL1hmaVFWb2l6ZTMvVGZQV2dCejNMc2RtQ3FUaHhkSzExVFc2UzJX?=
 =?utf-8?B?blpYWkxuZVlLNndaWnJSTHQrK2dnNkpGYkd6U2wwM1NsUi81eFRUOXp3N0k1?=
 =?utf-8?B?L3ZERjRsUUJiSjhWdWlVOVNyV1ZYTW9YSFVCZmdPY2xjQ0ozZG5ZOVpMZUpo?=
 =?utf-8?B?UnZvNWo4US9haHFtUjE2VEJTUjEvdGR6RGJzZ0xXR1ByWHdiNHA0MzVKNFVM?=
 =?utf-8?B?bGZRaS9KVXlNTG8veGtkQXZpTHNpZjBJNVEzc24vS256Y1FvcXNocWdpTXd0?=
 =?utf-8?B?cXNiTmNwNDJBOFpFL3BZTEx0ekFBQzR1bWdLVUlKckUyQitZVURIOGtHSGdr?=
 =?utf-8?B?SDIyQXdaQnNCbzcyc3dCK3U1Y1JaNmRVbFBjNjNGYnBsNDhFUm5zSmMyTUxY?=
 =?utf-8?B?WFU4SEhWZG5JTm4yNlphOEJVdkNKQ2k5dDlCaVRsY25UT3BwVUUyNEthTTVy?=
 =?utf-8?B?eEJPTE0xdzkwRXZQTnh2QmtCalNpQ2RXUzBQVCtIYlExbFYzUkkzVmJvbldP?=
 =?utf-8?B?aHhjbGhqVTZjZXU5d1B6S25rZDNLRjRqQUdib2s2enRTNVZ1Q0tQdlk2aEpQ?=
 =?utf-8?B?aTltVzJMejhMRUc1WlRFZXBNWWk5aGFtazlCVnFmdkdFVks1VW5aODFuak8v?=
 =?utf-8?B?NlkrNi92MEhlYUZRejdDT1llY3hQcmNNdmh0bHRNTWFKd0J2RndqZ0lieGtw?=
 =?utf-8?B?Q01NaVkwOWwvKzlxTFNvTFpKVEFJdyt2N3pSUXZ1ekdSSlBQMnZ2Uld3R0tz?=
 =?utf-8?B?dnFLQSs2czU0ZzJucGJvUzNsdENhZzdEa0pGWlFSZi9meWdacUp4WnpWRk9p?=
 =?utf-8?B?Y1hHMDFxZThWVEdxT2M4ampwbGNVVzRTMmtYdmpMVDJ6SVhENkVoR2l3RmJ0?=
 =?utf-8?B?VVpBdDZ0YzduaC9ZOUJRZkREa1dDVERsMldWSGcxUnpPSXVCRktjd1M0Yjdr?=
 =?utf-8?Q?qhmiz5/DfZyhI3JLKV07DhwtG9Fu7FgZszBM1?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b3d5f57-0a6a-4305-937b-08df4fcf7cba
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:21:08.0484 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pfqurEalw/AlNT65tQvQEi1UoM51YJibnXQ1k63svgqfxKkK+2k6JiMqkjvoEEtSBF0D9fPqtZ1x9CpxEIPSyxFDg9OjhBdkvfr9o+kLf6rJeMOWrA+5hhGIC1fwIfTX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10857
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Li <Frank.Li@nxp.com>


On Fri, 20 Nov 2026 12:50:35 +0000, Laurentiu Palcu wrote:
> This patch-set adds support for the i.MX94 Display Control Interface.
>
> Thanks,
> Laurentiu

Applied, thanks!

[3/5] dt-bindings: clock: nxp,imx95-blk-ctl: Add LDB bridge child node
      commit: 47a763860dba74f7681dd8b5858564b1daad05ae

Abel vesa: it have not touch clock driver code. I picked up. if you have
any concern, let me know

[4/5] arm64: dts: imx94: Add display pipeline nodes
      commit: 459415838ddff05f360a07c33353e1a14ea367e8
[5/5] arm64: dts: imx943-evk: Add display support using IT6263
      commit: 3109dc36cb90dffe2a530bed8bf698dde3b5ee74

Best regards,
--
Frank Li <Frank.Li@nxp.com>
