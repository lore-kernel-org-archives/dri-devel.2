Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1487F606A324
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=advantech.com header.i=@advantech.com header.a=rsa-sha256 header.s=selector2 header.b=OP9wV2cG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43C6810F484;
	Mon,  7 Dec 2026 16:32:09 +0000 (UTC)
Received: from TYPPR03CU001.outbound.protection.outlook.com
 (mail-japaneastazon11022140.outbound.protection.outlook.com [52.101.126.140])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92A8910E1E0
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:32:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CF/eKalRowx6JojMJoakbsWEGpCXSnLQYBpKbQ0k+jjQ3DcsE35Z6t3Jvzo+SP+XEuXmvsZXP4kgdLbRiOXC+JSqkQzz8GhENYyrus3FG31xemX9FRQtV0tzvo8ZQ9ljMFkRAGBEU9RnBRNO1Eh0IXFEMJK4K0aitkGi4X2o/tm0VRtmh5jaY0iwymcx59qk6yQnXdcqAoWzHRDFO0tvjYUB07VLPMp1y1g1fYfJOeGJ9c7ibGGMLNC6WLjVVJ9y0hWLcXX5diwdIfazDsdqG/dHgJz5CoVZoVa2G99yUQEarOwDX2e32p2ekBepVYAfkqqlah86jU4gaJdUsGJVOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XasZpsTvSHB9M06UXEgVikny7PDAHptJbLwD8loGf3E=;
 b=M1SXES5FhyidBPj9CL0jmuIuoffqtSFx1uq20AfB+hlBQ2D+ZSXt7PC0awwb3GVfPEm9E8y3m9Gp5Yw/FGQDwFN0kUEdeBGymXWZEfRFoYOjWvn8qhHORNuI3e6XBEjOSMKLy89AgkhjbUbK06sNTFb8/Ss50noVxzOjCG5i/d2dad3RsxlOxo5QWleFAjxH+rN4FCTItwBzf8s+FH1Xk46nrZdT/G2i8etfQVnil1fvyAXfKjstTN2n0B/i36h8HC9N4t0dYhb1ZQjuUvqKIhZHlkjDZNA2v2nf7Bctaw3iBfSMTQhEhSam0mpz7T2KHw7/1eBwj4T0eaNb7U4bIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=advantech.de; dmarc=pass action=none header.from=advantech.com; 
 dkim=pass header.d=advantech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=advantech.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XasZpsTvSHB9M06UXEgVikny7PDAHptJbLwD8loGf3E=;
 b=OP9wV2cGBXsFn0Kl0KS+hN6ExLjlVzhaAgagZonNFwRE9QZxixQUWabHV4n3dD1f12FIildDtuMACj3/A1YCRZHk9zfuBCky1K7bJ7fHnETuWoiZztopmbvuvCCtjKhQls9V8gOA/IoETF7caEpK9dwOkmwL9uMgXrbzhxjxQZZdtJFMX/L/GoYg17h1hpoTcWwhJD9/AjI7UR4wpbHz6z4+4N9YIL8WFRdUhy5mVzjQozzSZc66fi5X5nIChlkKhZr8wEOxThy2glSmZIFFmi6zcaRVPAmMRlqYLPsLw0+sky6evHeZvhmDol5WZUlZeqVMmYlVFT8U4RRsqD2VwQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=advantech.com;
Received: from TY0PR02MB7150.apcprd02.prod.outlook.com (2603:1096:405:8::9) by
 JH0PR02MB7596.apcprd02.prod.outlook.com with HTTP via P2P;
 Mon, 7 Dec 2026 16:31:57 +0000
Received: from TY0PR02MB7150.apcprd02.prod.outlook.com
 ([fe80::b4a4:8ef5:d8f0:169b]) by TY0PR02MB7150.apcprd02.prod.outlook.com
 ([fe80::b4a4:8ef5:d8f0:169b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:31:57 +0000
From: Ramiro Oliveira <ramiro.oliveira@advantech.com>
Date: Mon, 07 Dec 2026 17:31:06 +0100
Subject: [PATCH v3 5/6] backlight: add Advantech EIO Backlight driver
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-upstream-v3-v3-5-edf087ac8ae3@advantech.com>
References: <20261207-upstream-v3-v3-0-edf087ac8ae3@advantech.com>
In-Reply-To: <20261207-upstream-v3-v3-0-edf087ac8ae3@advantech.com>
To: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
 Andi Shyti <andi.shyti@kernel.org>, Daniel Thompson <danielt@kernel.org>, 
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>
Cc: linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 linux-gpio@vger.kernel.org, linux-hwmon@vger.kernel.org, 
 linux-i2c@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-fbdev@vger.kernel.org, linux-watchdog@vger.kernel.org, 
 Wenkai Chung <wenkai.chung@advantech.com.tw>, 
 Francisco Aragon-Trivino <francisco.aragon-trivino@advantech.com>, 
 Hongzhi Wang <hongzhi.wang@advantech.com>, 
 Mikhail Tsukerman <mikhail.tsukerman@advantech.com>, 
 Thomas Kastner <thomas.kastner@advantech.com>, 
 Ramiro Oliveira <ramiro.oliveira@advantech.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7647;
 i=ramiro.oliveira@advantech.com; h=from:subject:message-id;
 bh=ZwFlAURZ0jzAAU9NpCktY6pQfByy5k59sFMEXJ4zL3Q=;
 b=owEB7QES/pANAwAKAc7t0Ke8vbAJAcsmYgBrFt9V1GLgfubQbJBekJChxH9R30JcwayTbP0C/
 Qg0vthu2IuJAbMEAAEKAB0WIQS1Nkng0ZvJmBKh6GLO7dCnvL2wCQUCaxbfVQAKCRDO7dCnvL2w
 CUAPC/4k9CwKx6sZnPbDgKYad+Uj/oVzHe9axfM7cvGgsSGoRtk+WsNaecemOVEtarrfI+oS1yZ
 tce8vZIZ4EVFz/FyF08e5iInj9YxoSn3XEo3zvSeeg1d/dg8NiT0iXbZ456jImjROm0Wm9ypQY5
 OLxUFQhytcErr/quUjfQ5S8xw7N1NnpYzs+sJ/qN7RParHE0AWfujgMI3F1caYZZGcYC28cuFGU
 MfBM+9HaRWkJAOgIGgGKIDwNxOMKNCqpAUUYmQTzupcPipa+8UQoEZYRsa6RB/GwsHkMmhn7JZ9
 eRJPT1NMlqksKYnV2nGwGBeiFLB1If0BujIO6/PEXqvo7yQ1HmCEnlAvlhzXHjul7E3u89cRgMl
 LVRBsGQb56Tv+l7GLoeKxHjP5w9fqJjsj3a21wSO1jebewZAjX6DSrYZEOuBjpSktNkas5SyVwz
 NPlmB9D81YY12FWJ1ATSvEAonZ7SFpoUApZukgObeaIYkiknPCAfSuRym/EdsN+mjGilk=
X-Developer-Key: i=ramiro.oliveira@advantech.com; a=openpgp;
 fpr=B53649E0D19BC99812A1E862CEEDD0A7BCBDB009
X-ClientProxiedBy: FR4P281CA0179.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b7::9) To TY0PR02MB7150.apcprd02.prod.outlook.com
 (2603:1096:405:8::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TY0PR02MB7150:EE_|JH0PR02MB7596:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4edb70db-c3c7-4c2b-b0a3-c6a4e2be7f74
request-id: 6558a57e-9e4d-4b17-808a-08df547f9c65
X-MS-Office365-Filtering-Correlation-Id: 6558a57e-9e4d-4b17-808a-08df547f9c65
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|1800799024|7416014|376014|366016|23010399003|55112099003|38350700014|10067099003|56012099006|261021121427099003|261021135927099003|261026140227099003|261022075727099003|261022113327099003|261022105027099003|261026121527099003|261009223027099003|261009221227099003|261028144727099003|261102123227099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: fAX4YwnB100d+x2a/0oz476nbt43r0f5sIwz2JR4/i1UiD8rODdJwgcmqORsYYg2406C7OG3UrNrD0lc4nY+ejNscEqQd9YOZjwwEgxCm4WUwPOJX82+cDXMzIpI2dQsdx71pLwGw8cr5uWlNcowYWcoRHkxCzOy02b10QJQYWlC8dIBdUmxnCj4+klzjPSiLdH+gJIp0N44ewCwmWAzFID/rQX2jBAz5EmdhEaeVQJHrE1wrziiauYRpxDEGYe8zP17WRNmqrbt6OhwoMV2YiVdp5Qw5ctEpH93v+p20wTtfylAzWAq7cOYFGdlAdT3cWpiyjPThy4cEllm2CNtm5/1pdp64BNPm4xhphAZLHBAcR3eLk9Rzr0REOZLB4RIyho0A8MIz4489Bh5GJXb03oXKP+R8McF8OLm59wB47kDILu2I6Q+BubWR5V+0kk71eKz/jkhp70lPsDy+AOBGHz4eal3QAlVVH2gRI0mpFbmilrhSS+6lN4dI3pmbejYhHHYhnT664UKFT8I0xD0QJR6R+2Bu25ZVFhx6cFBkw816eaEwnI/awQmpcqis7Thrav/ayTc+/gzpdzO16PcRSqNJdNphwSWe7c38muBM9TwI7JWAMfnEYr7DdlpvlPxP12kGMRpOdbG7HQXVXLzgWaEvLJNQpWVRzM9CPpspHafqIIbYruV5qvVv/UdBLI2gZU/woGJYeoCkfFw7OJxXPwDTPs5G99cQdNrKlpD/gw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(1800799024)(7416014)(376014)(366016)(23010399003)(55112099003)(38350700014)(10067099003)(56012099006)(261021121427099003)(261021135927099003)(261026140227099003)(261022075727099003)(261022113327099003)(261022105027099003)(261026121527099003)(261009223027099003)(261009221227099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MHBlcHdDVmRSUDI2b01rdGdCb05uNExTK0loWDlyR0ZMWkdnaUZ2eTdJb01t?=
 =?utf-8?B?bjc2VWxqZWZEOHJnUExIZko4WjJ4VmxTZXlNOHcrdERGbXlzSHdxUG5SblFn?=
 =?utf-8?B?TG8yTVo4T3hoWFpCeE5DeGVkMS9LVXZrdVUwd2hwLzNuRHh3a0d0Q0k5RWVH?=
 =?utf-8?B?THFrNnZCeGN3UmpkTEE0Y1pkcmJhcXRrNkozMmdYNmZjN1ZuS2NPb244eUow?=
 =?utf-8?B?alhCdFFiL2NUNEUwN05rSHZiaFlNS3BIMmxMSitmL3BreStnQkVRVXZwUEJ1?=
 =?utf-8?B?NG5PSWxWQ29kaFVjS2hzVDJrZDZibDF5eEpPSU8wQmJqTm9OanhPSVd1NXdO?=
 =?utf-8?B?TC9CbGcxSFlXV3F3VGlZc09oR1M2M0EyME9lOGQrL2FMbnB4Q0FZQ2dZeWNJ?=
 =?utf-8?B?d3ZQakRhd2VFblRaSVJyYk1tNHVwUW42cEhobC9pYjdUSFVDRHMrbmNKc3pC?=
 =?utf-8?B?V0pnQlY2LzJaTjl1N0NqdEhaRThuOFU1cDE0R20wdHFwWWw1MDBjOTJTWU9Z?=
 =?utf-8?B?eG9WdnoveGxqNUMrdndneHQ4NjVwK0tpNldsMjBtTEc4TVovY1VNT0NDdncz?=
 =?utf-8?B?OEREdDBRbVdBVjVjejdjZ2Z4TzlFSFRMZGZuaFNMM3JDbGp6N0pqMmNTckRk?=
 =?utf-8?B?WWhLdFFSN2JYRFM2S0xSSmdhbXM4UU9yUGxaTVlBdHg5TkNac3NkSXNPa2ZP?=
 =?utf-8?B?SGc2eGN5TytvUmJJN0ZUSjdIblhZVjBSVjBhUG5XUGNqRmxKcGZWSi9hWUVH?=
 =?utf-8?B?WjdKQnNyVHd4a2lBcjhCdm1LL05Ib3NuSi8yZ3IvS1pjZC9LcDVCd0hJZXRi?=
 =?utf-8?B?OTRLdkVEYkJGUk45b1ZreTAvSzFoaWNWb3pTd2RzdTBwdjFJRkRpamJxUWlG?=
 =?utf-8?B?UUFNVjVUQlZJeW40dEEwTGU2OVhoY2RPL01FeGc3VFNoNUYrbEtaN0t3N0tz?=
 =?utf-8?B?UTQ0NFk2aHJNQ1lCQnJoK0J3T05SWVJNOHo1RzZ0aWlmZXhqTmU5eENpTWZS?=
 =?utf-8?B?L2pqS29qWE05RnF3R1dMYU1HMzZHTnhIYlRFK2hOSXo0NzdlejNQRlhteWdT?=
 =?utf-8?B?NVBnUUxNK1VKRjJTK2NZNmxtMUxzeUlmOUgyZXVhRGw0Q1IrQkFadjNUNEND?=
 =?utf-8?B?TDZaKzJWbHZXL05Ua1lURUo4RUFWNHNmL0x0MkRmbnFlVFk4Slp4Z20wTWNq?=
 =?utf-8?B?RS8vNGd1RUxBSXp6VjYvNnJybWs5ZXA4SXNES1JkUkJ0RTc2eVBBTnAyYndL?=
 =?utf-8?B?ZG5maWxDT1MxeVVCMzVUL25Wb2RlUDNxdDVYSXpETzErQ3ZEUThWZElIT3Fp?=
 =?utf-8?B?Q0tOTzdxb1l6MGhEdnVjTUp0MDJrYTlvNmZiZUZxdXdkblZBSHBwc3Fua3lo?=
 =?utf-8?B?R1p0UzdzVHc3NjROOGFrM3F4RFJ1bk1iM2VIT0RlK3lUaUozMWxEaUhCTWt5?=
 =?utf-8?B?cGMrT1RaNVM2cEdodHM0U1Z6dURWaCt2YWhPYTFkUGRyMGErckcxVFJpcWRT?=
 =?utf-8?B?Q0xmTjlyU0s1eS95dTRZYUdIaVlPQ0FOb0ExQzVwMzNucVF1ZnAzOGdxb0Ir?=
 =?utf-8?B?ZDVscks3UFZGZWVEbG5SRERoK1VXZll0ODA0cUJkb2srZFRuSzlIZHBUTERF?=
 =?utf-8?B?OHJNd1FEQnJ6ZmFlRkxKd3I2a1pOUVg4SGhvU0pxaEZaTEczenFRZldFS245?=
 =?utf-8?B?R01CZnYycHdaNHNFSlVaMFdzcVNDTnZsY1M5U20wNXRldlhRNVNZOTJXOEp4?=
 =?utf-8?B?SkNIbEV3YS9QakU3WkpqS1Q4bVhzemxoNDU4SEZFS2dSYSswaFR6RGtsL0kz?=
 =?utf-8?B?U1g1c3ViTE10U3E2clczR0ZPT2hxdnp2a3V2WHNkYjVqcjVKSVc1SmpZeFJh?=
 =?utf-8?B?VGVVNkpIb2FyYjIycktQR3RMZzRzdHBIcjRnMHRQeXBoUmtXZzhYRHFMS1hE?=
 =?utf-8?B?eTNtVDExMzg5VTdmVEJvSm8xSEFuUUN2ejBaY29lQ05UczN1T0RNd0tCV016?=
 =?utf-8?B?QTlXK2NBM3dqd0lmcElmMTE1TzZYajIzeElmNUNRd2NEZjVHTkpQRDdnOXdN?=
 =?utf-8?B?d1FhM2wxdmF2YlV3OFpoMmY4bEt2eWlxWGM1eGxubjBlVmUyMnhGTFNFVCtU?=
 =?utf-8?B?WWZPeTBWMWQrdHpmaWtxV29YMHRqSm94L1owN0tvK0huanRHanc3WEtnSHdy?=
 =?utf-8?B?enNtdzdyUThYa3JvN0RsTCtRZFZIS2Z6ZmdKNGt4T1dldDdYSWpyREozeFFU?=
 =?utf-8?B?WjBhN1RKc1VvdUV2cFkzM1ptajVmZldNcUYxQzZVL3JPL3RpN2ZKdUE1SEpq?=
 =?utf-8?B?b1oyN3BkT2Npckw5Vklzd1JvOFRGcG9nQmxhbThGOXRZb0JVeDFZQkUySUpu?=
 =?utf-8?Q?SYIO3n5njrzjrzQg=3D?=
X-OriginatorOrg: advantech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6558a57e-9e4d-4b17-808a-08df547f9c65
X-MS-Exchange-CrossTenant-AuthSource: TY0PR02MB7150.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:31:57.2857 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: a77d40d9-dcba-4dda-b571-5f18e6da853f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KTYyVUZgEKYFQj2x+MoVCQWe3qIGgIdPR7XEL3fPA4IUcCPsCQX5Dw74hYIi0l5BUXE5NSJ1nxCudvawaVJ64IGokaiQG8tEyDlUm6xEpC8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR02MB7596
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a backlight controller driver for Advantech EIO embedded controllers.
The driver communicates with the embedded controller through PMC operations
via the eio_core framework.

Designed as a child driver of the eio_core MFD driver and is automatically
probed when the core driver is loaded.

Signed-off-by: Ramiro Oliveira <ramiro.oliveira@advantech.com>
---
 MAINTAINERS                      |   1 +
 drivers/video/backlight/Kconfig  |   6 ++
 drivers/video/backlight/Makefile |   1 +
 drivers/video/backlight/eio_bl.c | 214 +++++++++++++++++++++++++++++++++++++++
 4 files changed, 222 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 53c849898f8b..e5cb7a68e411 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -649,6 +649,7 @@ F:	drivers/gpio/gpio-eio.c
 F:	drivers/hwmon/eio-hwmon.c
 F:	drivers/i2c/busses/i2c-eio.c
 F:	drivers/mfd/eio_core.c
+F:	drivers/video/backlight/eio_bl.c
 F:	include/linux/mfd/eio.h
 
 ADVANTECH SWBTN DRIVER
diff --git a/drivers/video/backlight/Kconfig b/drivers/video/backlight/Kconfig
index dbf4ca23a9b6..ff635bc15a58 100644
--- a/drivers/video/backlight/Kconfig
+++ b/drivers/video/backlight/Kconfig
@@ -522,6 +522,12 @@ config BACKLIGHT_RAVE_SP
 	help
 	  Support for backlight control on RAVE SP device.
 
+config BACKLIGHT_EIO
+	tristate "Advantech EIO Backlight"
+	depends on MFD_EIO && BACKLIGHT_CLASS_DEVICE
+	help
+	  Backlight driver for Advantech EIO.
+
 config BACKLIGHT_LED
 	tristate "Generic LED based Backlight Driver"
 	depends on LEDS_CLASS && OF
diff --git a/drivers/video/backlight/Makefile b/drivers/video/backlight/Makefile
index 34469711c6cd..724246242526 100644
--- a/drivers/video/backlight/Makefile
+++ b/drivers/video/backlight/Makefile
@@ -31,6 +31,7 @@ obj-$(CONFIG_BACKLIGHT_CGBC)		+= cgbc_bl.o
 obj-$(CONFIG_BACKLIGHT_CLASS_DEVICE)	+= backlight.o
 obj-$(CONFIG_BACKLIGHT_DA903X)		+= da903x_bl.o
 obj-$(CONFIG_BACKLIGHT_DA9052)		+= da9052_bl.o
+obj-$(CONFIG_BACKLIGHT_EIO)		+= eio_bl.o
 obj-$(CONFIG_BACKLIGHT_EP93XX)		+= ep93xx_bl.o
 obj-$(CONFIG_BACKLIGHT_GPIO)		+= gpio_backlight.o
 obj-$(CONFIG_BACKLIGHT_HP680)		+= hp680_bl.o
diff --git a/drivers/video/backlight/eio_bl.c b/drivers/video/backlight/eio_bl.c
new file mode 100644
index 000000000000..95bd963d7a21
--- /dev/null
+++ b/drivers/video/backlight/eio_bl.c
@@ -0,0 +1,214 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Backlight driver for Advantech EIO Embedded controller.
+ *
+ * Copyright (C) 2025 Advantech Corporation. All rights reserved.
+ */
+
+#include <linux/backlight.h>
+#include <linux/errno.h>
+#include <linux/mfd/core.h>
+#include <linux/mfd/eio.h>
+#include <linux/module.h>
+#include <linux/uaccess.h>
+
+#define PMC_BL_WRITE		0x20
+#define PMC_BL_READ		0x21
+
+#define BL_CTRL_STATUS		0x00
+#define BL_CTRL_ENABLE		0x12
+#define BL_CTRL_ENABLE_INVERT	0x13
+#define BL_CTRL_DUTY		0x14
+#define BL_CTRL_INVERT		0x15
+#define BL_CTRL_FREQ		0x16
+
+#define BL_MAX			2
+
+#define BL_STATUS_AVAIL		0x01
+#define BL_ENABLE_OFF		0x00
+#define BL_ENABLE_ON		0x01
+#define BL_ENABLE_AUTO		BIT(1)
+
+#define THERMAL_MAX		100
+
+struct eio_bl_dev {
+	struct device *mfd;
+	u32 bri_freq;
+	u8 bri_invert;
+	u8 bl_power_invert;
+	u8 status;
+	u8 enabled;
+	u8 id;
+};
+
+static int pmc_write(struct device *mfd, u8 ctrl, u8 dev_id, void *data)
+{
+	struct pmc_op op = {
+		.cmd       = PMC_BL_WRITE,
+		.control   = ctrl,
+		.device_id = dev_id,
+		.payload   = (u8 *)data,
+		.size      = (ctrl == BL_CTRL_FREQ) ? 4 : 1,
+	};
+
+	return eio_core_pmc_operation(mfd, &op);
+}
+
+static int pmc_read(struct device *mfd, u8 ctrl, u8 dev_id, void *data)
+{
+	struct pmc_op op = {
+		.cmd       = PMC_BL_READ,
+		.control   = ctrl,
+		.device_id = dev_id,
+		.payload   = (u8 *)data,
+		.size      = (ctrl == BL_CTRL_FREQ) ? 4 : 1,
+	};
+
+	return eio_core_pmc_operation(mfd, &op);
+}
+
+static int bl_update_status(struct backlight_device *bl)
+{
+	struct eio_bl_dev *eio_bl = bl_get_data(bl);
+	u8 duty = clamp_val(backlight_get_brightness(bl), 0, THERMAL_MAX);
+	u8 sw = !(backlight_is_blank(bl));
+	int ret;
+
+	/* Setup PWM duty */
+	ret = pmc_write(eio_bl->mfd, BL_CTRL_DUTY, eio_bl->id, &duty);
+	if (ret)
+		return ret;
+
+	/* Setup backlight enable pin */
+	return pmc_write(eio_bl->mfd, BL_CTRL_ENABLE, eio_bl->id, &sw);
+}
+
+static int bl_get_brightness(struct backlight_device *bl)
+{
+	struct eio_bl_dev *eio_bl = bl_get_data(bl);
+	u8 duty = 0;
+	int ret;
+
+	ret = pmc_read(eio_bl->mfd, BL_CTRL_DUTY, eio_bl->id, &duty);
+
+	if (ret)
+		return ret;
+
+	return duty;
+}
+
+static const struct backlight_ops bl_ops = {
+	.get_brightness = bl_get_brightness,
+	.update_status	= bl_update_status,
+	.options	= BL_CORE_SUSPENDRESUME,
+};
+
+static int bl_init(struct eio_bl_dev *eio_bl, int id,
+		   struct backlight_properties *props)
+{
+	int ret;
+	struct device *dev = eio_bl->mfd;
+
+	/* Check EC-supported backlight */
+	ret = pmc_read(dev, BL_CTRL_STATUS, id, &eio_bl->status);
+	if (ret)
+		return ret;
+
+	if (!(eio_bl->status & BL_STATUS_AVAIL)) {
+		dev_dbg(dev, "eio_bl%d hardware report disabled.\n", id);
+		return -ENODEV;
+	}
+
+	ret = pmc_read(dev, BL_CTRL_DUTY, id, &props->brightness);
+	if (ret)
+		return ret;
+
+	ret = pmc_read(dev, BL_CTRL_INVERT, id, &eio_bl->bri_invert);
+	if (ret)
+		return ret;
+
+	ret = pmc_read(dev, BL_CTRL_FREQ, id, &eio_bl->bri_freq);
+	if (ret)
+		return ret;
+
+	ret = pmc_read(dev, BL_CTRL_ENABLE_INVERT, id, &eio_bl->bl_power_invert);
+	if (ret)
+		return ret;
+
+	/* Read power state */
+	ret = pmc_read(dev, BL_CTRL_ENABLE, id, &eio_bl->enabled);
+	if (ret)
+		return ret;
+
+	props->power = eio_bl->enabled ? BACKLIGHT_POWER_ON : BACKLIGHT_POWER_OFF;
+
+	return 0;
+}
+
+static int bl_probe(struct platform_device *pdev)
+{
+	u8 id;
+	struct device *dev = &pdev->dev;
+	struct eio_dev *eio_dev = dev_get_drvdata(dev->parent);
+
+	if (!eio_dev) {
+		dev_err(dev, "eio_core not present\n");
+		return -ENODEV;
+	}
+
+	for (id = 0; id < BL_MAX; id++) {
+		int ret;
+		char name[32];
+		struct backlight_properties props;
+		struct eio_bl_dev *eio_bl;
+		struct backlight_device *bl;
+
+		memset(&props, 0, sizeof(props));
+		props.type           = BACKLIGHT_RAW;
+		props.max_brightness = THERMAL_MAX;
+		props.power          = BACKLIGHT_POWER_OFF;
+		props.brightness     = props.max_brightness;
+		props.scale	     = BACKLIGHT_SCALE_NON_LINEAR;
+
+		eio_bl = devm_kzalloc(dev, sizeof(*eio_bl), GFP_KERNEL);
+		if (!eio_bl)
+			return -ENOMEM;
+
+		eio_bl->mfd = dev->parent;
+		eio_bl->id  = id;
+
+		ret = bl_init(eio_bl, id, &props);
+		if (ret) {
+			dev_dbg(dev, "%d No Backlight %u enabled!\n", ret, id);
+			continue;
+		}
+
+		snprintf(name, sizeof(name), "%s%u", pdev->name, id);
+
+		bl = devm_backlight_device_register(dev, name, dev, eio_bl, &bl_ops, &props);
+		if (IS_ERR(bl)) {
+			ret = PTR_ERR(bl);
+			if (ret == -EPROBE_DEFER)
+				return ret;
+
+			dev_err(dev, "register %s failed: %d\n", name, ret);
+			continue;
+		}
+	}
+
+	return 0;
+}
+
+static struct platform_driver bl_driver = {
+	.probe  = bl_probe,
+	.driver = {
+		.name = "eio_bl",
+	},
+};
+
+module_platform_driver(bl_driver);
+
+MODULE_AUTHOR("Wenkai Chung <wenkai.chung@advantech.com.tw>");
+MODULE_AUTHOR("Ramiro Oliveira <ramiro.oliveira@advantech.com>");
+MODULE_DESCRIPTION("Backlight driver for Advantech EIO embedded controller");
+MODULE_LICENSE("GPL");

-- 
2.43.0

