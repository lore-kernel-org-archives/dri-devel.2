Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63104606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kYpoL279
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B4DE410E550;
	Mon,  7 Dec 2026 13:03:42 +0000 (UTC)
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazon11013069.outbound.protection.outlook.com [40.107.159.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A36B10E550
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:03:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BI9JiREH4z6pIYYs2R5ZORu71VMCSoNQxhWV5R6rDTnX6d297+HhzR1c+eg4EPXu0VdZpCYZDAxf6tCtR+tK9DPefc27VvBG/jrc2n6wD7YbXk5C25y88qDqgNC/dhyLGlpftmG4WzHqHqHM94CWT+WSWiPr7073Iy0/PY9da9ns6mZAOA3iknGqvXqNso4mmsdUtJ2QgubW2soAl7rqIP6RDAXJeL1lP+lp0IphElqy7lwk0Vs4BUtBCu6xWZfLkUF4Kk5dPl0193NFCY/M+wdbbbTT4tkIVzDq+CZd42dBPRdw17VK6X7RZAqmxSxJBimUK3a4KDMH3t4v9AyTMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nzCQANKGTeAnbUbnJytak9YiYxPDmgIO7uXSpq4FTRw=;
 b=Sn64IdOElNUdFyYPtC6RoV5a+JLS9u1InXwibSTdEg0IrywZrTivZNp9gUN/SEle398CjS/OnUqayGZfg7qPyK1HcR24MjrZOGE2KeLtKDFFl0oDeOodmtQlgdj5X75mHgGrWGKuMNODZ5LtcG+IvWWvvzDbRr1W2wIg4onDMzmod3IIibPPQauRuDbBfMXTFR2ekRzznpeQJgeyEZ+5XAsh6YtQklls8YC8ofRpno5Rm+SC7sSgPZL9wAufhbIJPnLppqh4EDvTpVU/Bnhy7YJNE0OfVRWS5+V/aXmd0BhFVXx1pNw2a1atVJGLBh4yM6u+ffHg+9A34hE3dG4yEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nzCQANKGTeAnbUbnJytak9YiYxPDmgIO7uXSpq4FTRw=;
 b=kYpoL279jKLRt56Ng67t0s5cjag6hgM6cmaQ+Ng+Kgo8izHNEO243xWEtvE1ccMRX20Y9UlCRHXH0HNN7V9hugyvQSpiko3HGow86F0pqbiHvyoBfdFkY9kb9bV2KC0T3YNja8zQhKe9d74dASwOzXfApP0hGf5IZI0rKDNduIogFYKxvs1Ib3fdL+aOZN0hc9NLA8TzrKi/pTrd8DGpqJ6DQt4RohIIDaVP5J5o7eBA/hueIE6VbXeDd8QdzEqms8mUqmKcGJyrnpR/IFKsceWxH5B8Ba/tAaFnR4XlDVgUG7NC7NaXb7IV6QRZ3HikkS+Wy/oqXWCS/gGLYZCpFQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB12316.eurprd04.prod.outlook.com (2603:10a6:150:2c6::8)
 by VI2PR04MB11195.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 7 Dec 2026 13:03:19 +0000
Received: from GVXPR04MB12316.eurprd04.prod.outlook.com
 ([fe80::fc6e:ca22:f065:def4]) by GVXPR04MB12316.eurprd04.prod.outlook.com
 ([fe80::fc6e:ca22:f065:def4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:03:19 +0000
Message-ID: <88bff4b5-7991-4f19-b355-f04119519d8a@oss.nxp.com>
Date: Mon, 7 Dec 2026 15:07:09 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] arm64: defconfig: Enable Arm Ethos-U NPU driver
To: Lorena Tanase <tanaselorena3@gmail.com>, bjorn.andersson@oss.qualcomm.com
Cc: dmitry.baryshkov@oss.qualcomm.com, konrad.dybcio@oss.qualcomm.com,
 linusw@kernel.org, arnd@arndb.de, luca.weiss@fairphone.com,
 ebiggers@kernel.org, michal.simek@amd.com, sven@kernel.org,
 linux-kernel@vger.kernel.org, imx@lists.linux.dev, tomeu@tomeuvizoso.net,
 frank.li@nxp.com, daniel.baluta@nxp.com,
 linux-arm-kernel@lists.infradead.org, robh@kernel.org,
 dri-devel@lists.freedesktop.org, s.hauer@pengutronix.de,
 kernel@pengutronix.de, festevam@gmail.com
References: <20261207125106.11928-1-tanaselorena3@gmail.com>
Content-Language: en-US
From: Daniel Baluta <daniel.baluta@oss.nxp.com>
In-Reply-To: <20261207125106.11928-1-tanaselorena3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM0PR10CA0028.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:208:17c::38) To GVXPR04MB12316.eurprd04.prod.outlook.com
 (2603:10a6:150:2c6::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: GVXPR04MB12316:EE_|VI2PR04MB11195:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3a79c7b7-4f2d-4641-9f8d-8efa7e7d48aa
request-id: 6d8da46a-7dad-43fa-b5a2-08df54627751
X-MS-Office365-Filtering-Correlation-Id: 6d8da46a-7dad-43fa-b5a2-08df54627751
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|7416014|19092799006|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: WGvVDuscgd67nLG51iBQjm9Pc5INAbHCc+gdBbHuwCG6AxIeQE7X657OvcVJX/vXvYyWC6EPza/oCmjxzVLwTsgDiPysUKfM/P65vW7WtZYN6m7r/mITIoEd5bLJQD8dsx1UFkebcvbKFSteIcnZt7OI34MAMCROKO92p46x8ZLrtm8M71cT5IFPc7mjSGD3sNPfmv15Lz/32STiM8CsBk7sMJy6P8K9TVOBYQmzZymwEQyKIbyXBnLZ4LbvonORJrhjPAI57KjlSO/RB4lYLwdNiT8fs/bbpCaixRHWUjnBIdot1YTnrseT2Fw0NJiEqCq1Ww5nYZT+5WElxeb/zl5GwZZHHiXXAdiD6hybwUdskjfnttiyItoY/E9S3rcQ9ZCBJ7JqrC77YM5iM4HwLURv6413ugTSVqOxGaxBxOL2YGjdHLCkuEpQP50erJsqJD3fMAtKEYHi+CNX0rQSL6nxGt1UJoEmKFVfXkviEem4QnIkdqKX/GQjM19Wtgqc/ACnUTmg6fMsctQxQ3dcpMskMUL7zeTG9Sqr7KsviCC1plyjieB6HkODUhaHL0zSYo+FPsn3LQSLbDN4MW2QkK0wXQSFS7Sn0uo3E8yfOzAYluM4r+As5v5Zwq2aLQDrQ81nSQbxZaHzheRmw/PiRy+vAf0i8cbTzWwY1Kk9C3c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(19092799006)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VDhoU2hzMEJVU1JOTHdiWGduNUFRbWRzNFRDTnhrVUNkT2Q2Yk5HZU5jelJP?=
 =?utf-8?B?TTM0aFk3YjlSSzJJTmVQaW9uN1o3UVBkMUdqdnllR0ZFZ1lYSU1QN1FEMThH?=
 =?utf-8?B?VzI4TXB0d3ZGM21LendTMVM3dE9GNWlJQnJRR2MyK0w5RmJZS1pQS25Xakxv?=
 =?utf-8?B?SDJ2Z3dzekZ5YnNwMHBoRktMZk1ydU5ZNzU3QklPWGZpN0s3QzJFQWhmZHpw?=
 =?utf-8?B?aG5zVmpLa3FBUFp4WEYrU0ZJYUNMRGpocUtxbDVGY3NIbTZuai9qd2haMGxm?=
 =?utf-8?B?YTVrT0tQNkZxc0hnMDVuRTgwdnpMTmN2MjcrNTRHMGVQVEd4T0xaTTdYSXpR?=
 =?utf-8?B?dFBzWFBURXhIb3czcmZMaENCRW9PRDRQRjVRNWh2c1J6UUtnK3dZSmhnSnlB?=
 =?utf-8?B?YTZ0MzdYNjV2czJtZEVUZFRPRGFUR1Z6cmVTdURnSU5QZ2RNV2R3WVI5c1d2?=
 =?utf-8?B?cExNSUVCWVlmcUdIRVJxQ0s4b3dJMSsyV3Q1YWZuSEVJK2dpTzIrTlpnTzA1?=
 =?utf-8?B?MWpXRUkwV0tJQi9QRGsza25SUFlINTN4TFRsYVhFb1ViaHdvZkN2djB6ZzNt?=
 =?utf-8?B?VUVWOUlPVU5qRGViWk5KNTd6TkdBWGZVOFdJTzAwUzFDNWJuWWxod3JTbEJr?=
 =?utf-8?B?NFAyZ3o4TklUWXVKOCtCdUtSNTF6cDY5VlMvZlhXWnozRmx6WTdHNi9GaUNo?=
 =?utf-8?B?NHRTTk9xUXhHb0VsalYySlYyekJleGxaVkNGRVZLSnN6di85WTNiTnVYUWE2?=
 =?utf-8?B?THY2Z1J5d0NWbFcvakFaelJNYUZ4cHVVbGpOQ1RaRlVaZWJZbkZhUUxNaXpT?=
 =?utf-8?B?aUN1NW9FcnZ6QUNVOXlueDZDbmQvdXhRNHRkTXZNbDIxQTY4aXpKZzc3YzIw?=
 =?utf-8?B?WVEzZ2x4V2toc1NXNUlLOUtQUzlMcHZHTVh5cENsNGpZWk44TElpa2hMY0ps?=
 =?utf-8?B?MWZVUUUyU0l6dVByZ29aWWtkbHJpR21XTVcwZHdOSGtkR0ZqWm05K3h4TGVn?=
 =?utf-8?B?M0duTUxPWVU0b1l3OTlZckpkYmEwL3J4VlYzbStJS0JSN1RIdFl1clUxRGJ4?=
 =?utf-8?B?K2NQM2FMcWJFSjNXMzN2OExueWJWUmxnRXVOdGZnV3d6dEZyeHdpVDkwbzJK?=
 =?utf-8?B?elNaTmFzWUZDc0RCYzVlcDN3OWJ4M1c1VmtTL1dFZkVxUmRIOWxwRWtadFlT?=
 =?utf-8?B?Z0pJMTFmVUpxMGE3dkVmMDRMeWMwVUF2QXJIVERJZ3pib1lRbjUxbGV4dHhu?=
 =?utf-8?B?d1RuZWhtNnZpTk1hNit1dlM2MlFrVXNYS3pzVkl1ZzZwUURPc2h4MGtYQXV2?=
 =?utf-8?B?am1FWHBKVUpyU3UzOW9KZ1lwdmZud0g4VlVwem1vaUM4SEdUYUVacnREc0t5?=
 =?utf-8?B?M2RiKysyOElXSGVyQ2JTU040WDlNNU9tbmhEclVnSlk4MUdnb21IQzZmMWkz?=
 =?utf-8?B?WDlBZ3J2aUxYNU1UTGovSXBkaDljSERzOE1adjhwTlB5SzhTaUVlYUNlMnl1?=
 =?utf-8?B?VlFTRW1ueXQ1MnJhdVk1UWVJcE5CbXdweDJGU0FNSUNYUzFvVUs5OGJyZUMy?=
 =?utf-8?B?OWp1ZWVyY0FIclZhRWJoaXlneU1QZDY3alJUWldydW00dGF3RUx2KzZhcDFS?=
 =?utf-8?B?VmJxV0kwZXh3Si9GaGZLYUxaQkVRWHZDVTZBQ0tzbUFBYVR5N05WQy9zZHdo?=
 =?utf-8?B?Wjd3U0U5MlBLV3dRSVBTeXlLSE5aQXFFUVdVNlZUeUQ5NG8wMGR6aVFqT3BT?=
 =?utf-8?B?c0RJWWVKcXdSOStZdXEwRnVPVDh2OHZ6eG0yUEcyaXVmQ3RoRlQrcWFwY3Ez?=
 =?utf-8?B?dnViczNJa1M0TE1yOXYyY0c1VDlVb21FdGFnWE9BZmZpa1BQdmsvbDU0M3lO?=
 =?utf-8?B?bENrZUJRQjUxTnpkQXNSWTkzTlYvdUN6VHNra3ZkaGkzekJkVWFIK0o3Ykxy?=
 =?utf-8?B?V1pkdGdkSzQ1bnFwOGFVZVlFWXYwYklaK1grb0xPRmR6QTNNWGxEak5GKzRn?=
 =?utf-8?B?YUZ6QzhaVnFlaDRQUFljak5xczB6eXBkcG1hZUtnYlZsMnlyRXpmZ3J3UWFC?=
 =?utf-8?B?U3RpRXMwbmNaYWlYZmIzY2dPay9GV2NhdTVacmE2WUxjMWRUaVlVQW1mVDh5?=
 =?utf-8?B?bmZOeWdpa2tBR1dhSit4enRUVU1CWDVQV1hVQjBoVXVzREZ6bDFTWlhpVWhW?=
 =?utf-8?B?dnVVMTk1VERoU3lpTDBQVHcxbUN5T2lQakEybkMxNlF5WGlwTGYvbU5PcEFX?=
 =?utf-8?B?MzZXQnRCbHZVb2p2WGVjSnRVekNKTURmRnNjYlE3U05PWTV5ME5QYm13TTJD?=
 =?utf-8?B?QTVNeFNldUhiTEJ1OElDYmg0QjNZY29ySEFBNUxiQlRGVjZhOS9hdz09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d8da46a-7dad-43fa-b5a2-08df54627751
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB12316.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:03:19.8200 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Gv+ZYs8uU6og/RyJxS3n3smDvx0WGvbxXBGH0VldnibB5ZdznQDufb7za0I7Uxair19Dq6pwLe39o8CFtbpAKw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB11195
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 14:51, Lorena Tanase wrote:
> [You don't often get email from tanaselorena3@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> Enable the DRM accel framework and the Arm Ethos-U65/U85 NPU driver
> as a module, used on the NXP FRDM i.MX93 board.
> 
> Acked-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
> Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>


Reviewed-by: Daniel Baluta <daniel.baluta@nxp.com>

