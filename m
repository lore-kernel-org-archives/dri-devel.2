Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E6D606A326
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=advantech.com header.i=@advantech.com header.a=rsa-sha256 header.s=selector2 header.b=yaXds51U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0BB110F48A;
	Mon,  7 Dec 2026 16:31:44 +0000 (UTC)
Received: from TYDPR03CU002.outbound.protection.outlook.com
 (mail-japaneastazon11023097.outbound.protection.outlook.com [52.101.127.97])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6170B10F484
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:31:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UgNgGexZ1UHsYKotfGhl+sYYE7k4gg2yh4MoWxgEXuTqMFp3gyfjlJBKRs9b016FC/7zYiQLHMl6aYbLPErfZrrEHprRX651rDis70ejN49rbxQ9Qz/WnDVvNgH0k05CZmKr9dk6pLZfbbYRG7t7IdYhV1wsAI8CkT6vUi0t6fjmRaLtYooDgOJlhVfvqaodgE+d4wMdJpapUdU6aSp4gduvagLvw2UC+vVp+zRpsgH+p22QHaTjPe0usZlTwshruzBP/hlYS2TdE5kAIM9C+z05okLfWfm+RkxX9bhR/Qj/r0tmN7XxWVQi+zim+cMrecWw5zvgaZjdNnunbHr1cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U9bEtWkUkEz/t93w+pQYYR5HxGpeuyvPEqhVjoytsVM=;
 b=fX6KeUyLhS6i+mfeitHucoJ8NV1BjQNdbBzOAZQolhcFNvB5Qblr+hYjtT6wKr/nqP6PtV96YtQ4FcvYbpsCXr/oj+jF5K+7z9V5Nw5SjHBOpilN8QfF3N3EZ8o2Y2faD+rQg9zjC9ht+kTWTJrkxvhuEjI2q3esW/QCLZ2mcIemHKERf8cw5XwQN1MMe6641jCoS/DhyfpD50SGB6KvOCN8JUmHQqAX9yRF79brUmtdPYKqcy5Syr/GrC2zFAsXcQKPlMkKhIsPbBvseV/Qh7w2NgZ+Lz5z4Phh4jCJASFsGsOAxat9VMYVeYXqWjX1bHawrl9EXUSFZFxQYqNRSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=advantech.de; dmarc=pass action=none header.from=advantech.com; 
 dkim=pass header.d=advantech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=advantech.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U9bEtWkUkEz/t93w+pQYYR5HxGpeuyvPEqhVjoytsVM=;
 b=yaXds51UCs+gzYOf0v68oFXI7K6bda3ibBRtb4BeaGZyjpB2p9jXvEGQUAIbVmzM7TA230DmwyHaLnm1d3AVLo7TyGTpTkMZmnaunWk+Z5pU749Y8QcBDS+QA4fhjlqcU38BD46HJ2OeQOyR3TkAAvSXeLIautCnlYgIGe9Noj+XGKkPIiktbYEKuTOthedjhPb/f9Wc5xRQBMETgeBALBWUGC+SR0BdJyGokLoMOvoyTwmn8eMXcYC0a3fm4WJblcfTmt/Z88wnaxwud7X3w1ovKfGesT8wisia5kydgQGSzRHH9LWSbV0v37MxWAbH6uc2x7KlZpIICmYhZbtm9w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=advantech.com;
Received: from TY0PR02MB7150.apcprd02.prod.outlook.com (2603:1096:405:8::9) by
 SE3PR02MB9395.apcprd02.prod.outlook.com with HTTP via P2P;
 Mon, 7 Dec 2026 16:31:30 +0000
Received: from TY0PR02MB7150.apcprd02.prod.outlook.com
 ([fe80::b4a4:8ef5:d8f0:169b]) by TY0PR02MB7150.apcprd02.prod.outlook.com
 ([fe80::b4a4:8ef5:d8f0:169b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:31:30 +0000
From: Ramiro Oliveira <ramiro.oliveira@advantech.com>
Date: Mon, 07 Dec 2026 17:31:02 +0100
Subject: [PATCH v3 1/6] mfd: add Advantech EIO driver
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-upstream-v3-v3-1-edf087ac8ae3@advantech.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=22344;
 i=ramiro.oliveira@advantech.com; h=from:subject:message-id;
 bh=7f+VJOs6y1bJtFOl3bZQGsSQNoDaPHWuCeHylNgIGX0=;
 b=owEB7QES/pANAwAKAc7t0Ke8vbAJAcsmYgBrFt9UD/Nbdad4zuo2QoN67KQ3p3b81ohMPNzz/
 3h9CMsPV/SJAbMEAAEKAB0WIQS1Nkng0ZvJmBKh6GLO7dCnvL2wCQUCaxbfVAAKCRDO7dCnvL2w
 CXCHC/9QUKpSV9hJuRv8fPMkvmNqC+LRPvOpzi6Q37tPqLPT92rrGkTyAIdsbaHtAp7KHaNtPDS
 J+JoDphTG+LQ4XjJ+Bq0z95UO2/GISroG+TyNb1F98aWyuneSdDvQ5Iw8pAVjdr3P5IvfP1qvCE
 RIStDa4rZ7noAijxUv+bClVOiNMzhFerlFsENGTT8Y1kTNP9pTxeMGjwfQHDkeTaNOI3i5yUG2I
 pCuw2Aai2Ii4cErh0N/izMPGgXaEeeAlqOkzyPsu30IpaHkAJudCMT2/OR19gq4eHUUXrRF9JVy
 Lw1buKX731j9mHSkaOJqNtsVk1/kz5v6bGFS0o67EG41jfK7eedfHrt+l+Z0CsFQEXqRgbarAbH
 ln4+ODA7JX/GyQSvNiQdHrxQ6uaKG6ubXoCnaKdCRKnF57fQNtxH/ziC86q7x7ZzhmpcWNUkg7s
 1l1AUnCeLWdO+xjbcF6kkRZ73eaL4vWyxexmJKOI0rqyIsBMDrys+NON25BlG5vppkWDg=
X-Developer-Key: i=ramiro.oliveira@advantech.com; a=openpgp;
 fpr=B53649E0D19BC99812A1E862CEEDD0A7BCBDB009
X-ClientProxiedBy: FR4P281CA0179.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b7::9) To TY0PR02MB7150.apcprd02.prod.outlook.com
 (2603:1096:405:8::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TY0PR02MB7150:EE_|SE3PR02MB9395:EE_
X-MS-PublicTrafficType: Email
client-request-id: 16c5758a-b8dc-4c4b-a508-25a1201921d7
request-id: dff0107a-e679-44d3-bbcc-08df547f8c57
X-MS-Office365-Filtering-Correlation-Id: dff0107a-e679-44d3-bbcc-08df547f8c57
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|52116014|366016|23010399003|7416014|1800799024|11063799006|6133799003|261009223027099003|3023799007|55112099003|18002099003|22082099003|56012099006|261102130727099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003|261022075727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: Vxa1lSm3AkBagzjoYFfJH98c7RUF84XWBW1XCTTove/V0o7UcZAvJ1xVNiCwRajTuMClXwGZLUkfhrf5bUe4av1nFlfQxkAzlTbymoWs60Cg+v120AAFtIwfZxJRvYwRoaMs1AUGBChqHa+y2Va1J+AR87Tiou7cFdYLeIyu0ySDWe2VwGaSje5iNzvw6CWUN6sHGLAihni0FRtHZDlc68/3f965itVot+wnyk3dT18BJyrIwH24gpu93f2oP90hu2593AbhKBb18bdyhXCIiZp6kqxadK8hnXD9QpVrb1/NU2wPRwG2QbZpkYkMSQYNIuKcDCR5/InkMa+YIxacWCi2ijCK8gGxMzH3guxQjyw3Aa6qQPOwQMLNg6rSdCNHVtEiRG8dj8tjsXuphw0Shq062ffulvI4FwGwAfKffeMkGJtjfrOnOLrkIuZnOcn133E5BsX5/pJdsGEox6LF9KQ0VHdUg+ufJ/YWGebLAC1ft9MhLBNBzJ/9xjmDL9IToj39qSOvfgBXftnyHLaOJEn9dCp/b1rT1g2BnPI5zPg276nDn2Gl/Eh++fKSIW89E41ucchX49yTQYDWBxk8piE2vmyKtFAU6FX+Q8CRrwUTiCtxud1fSVa6sULj9x8CU7T7YGYLNYtXwmEI+9mZadmku+zSpDJZThQb6GR192aV4VReAtD0Wz4gdOpAw4Beo/sFDoLOF2C9rGUauvI48G0593/32aCPw+EbgFgqiU8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(52116014)(366016)(23010399003)(7416014)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(55112099003)(18002099003)(22082099003)(56012099006)(261102130727099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z2toNUZZMWxZOWNxam41THRsb0huZTl1dHJpb1FNVGF2ZlpzeHV6VzVVbVp5?=
 =?utf-8?B?YWgxOVFBNkoxNEh6bE5CTkJsS2MvSXdXcjlOL0RiTXBSc3NFTXpSZ0QzMmtG?=
 =?utf-8?B?ZktPUEpKZDc2VmZrOENTQzhMSGRSR095VWVRMFpMSHJ0cythYzRZbHlHWGxU?=
 =?utf-8?B?MmZFQ2NWT0ZDU2d0ZWd3ZDJsdjY1c3JLdHc3MU01SlFCbTVyQU14UG1ncHJJ?=
 =?utf-8?B?S25YZC95ZkRGWGRpb0pnNXZIQ1dCWWhpWWhYNU5Qc3M5YmpWeW9NOWFjMmRU?=
 =?utf-8?B?Z0g1dHlTZ2tnU3NoMnVlMWNvcitIMGFvamQzdjYwOVJidDFnckNRbkgwZkts?=
 =?utf-8?B?UHpGK0hZMi9IODlYdkdPYmV3dFd5MDcyL20rUkJEVVhIdG1WMnFCbnFpcjJt?=
 =?utf-8?B?YlhBdmJYeDg3by9vcWFMZnJjaGpaQUdUMWZ3dDFPUUphdVZkbW03b1VtUmll?=
 =?utf-8?B?Zmc2WWk2MlBqZEtRSGVVa2NvVnZjZWhLcjVya2NSbVZUb2dRdUtFWDdYK3Qy?=
 =?utf-8?B?N3lKQXdBbzVmb0tZa0hpRS9Ld1ZqZnZYekluSy8rT001WTIyZkpmL1NkYWU2?=
 =?utf-8?B?UXFSUlpDUlg2eUpHZWhqMkV1OFpvc1BGYlJpLzd5dDhkMzRiV2R1NlFFUVJC?=
 =?utf-8?B?Sm1SZ0tya09oMjdpdlZDb3YzNkNFbkN2eXVRSmE4eTlMdEpoWWRSV3VFc3gw?=
 =?utf-8?B?SEpXV0NIcGNUSHFJaHNhRHhuSEZDSUlWcXlYUk1LY1ExQlVUWG1xUGRBZCtR?=
 =?utf-8?B?UEJqeFgwOXdQU3UvME5NcTI4V0tFd1hIeWRQQVJLR3EyZFRJNXhOd2lGV1Zu?=
 =?utf-8?B?ZmZ5VUpNMlpKQXlUOUN3ek9ldjhvM0JBUGtYb25wUlU1Q0tyVDVZMFFEclQ0?=
 =?utf-8?B?T0xmVVVxK1pnY25ENk5BajNqK2xIdFJEU05SQmNDZVN2ZmFBWHFRL0JuZFdC?=
 =?utf-8?B?YmlWVHdjMmE5dUxVaTdpbmpYNkQ2N2pXOHlUOUUvNStzYmJXWUE4UDV2dUIw?=
 =?utf-8?B?NFF6a0tSejIxb1dJSXNidCsvQlNqcHgyc2JXekpKSFZoamdoenk1QXB2UkVB?=
 =?utf-8?B?eFZkOTdFcTNjeFhOMWVzVmlFem9Ydm1vNjArNlZQNUMyRGNCTkpmNXRCM2JR?=
 =?utf-8?B?S2VnZ25IRVpYSWFoNitLb21kcFZzZ3BCMmk4dGw4WEFUWG5SQWhVVnZwZll0?=
 =?utf-8?B?WnNTclBiNUtVb0VLcEc1bDNlSFJTUCsrbFBlRFp3Mzk3bmluOGRvdEJ2Q3M2?=
 =?utf-8?B?bFloOVB6ZDVCU2R2bjNNS0taYnBMT1BkM1NITzVKU2Z1OWVXUWUxNFE0dzhB?=
 =?utf-8?B?SENhUnQ0dlFvQzI3QWVZSEUvRzczZWNoTUlDVlFldW1aSWlSTjE5RU5MWlVj?=
 =?utf-8?B?T3V0YW1iRGhqZlV5cXZRN0REZEt3VmdKczFXN1BUUUhIamJUbzV6dkt0d2du?=
 =?utf-8?B?QjFuZFYzNTYveFBLK1htQzlYUjluL0NsaVcvMGlxbldkVFhYNWJhZHZWODBJ?=
 =?utf-8?B?R0dNekw1OGlBa1kyenR3Wlh4c0RITGFDSVZiTmFOTmFncjB6NHVMRXFuQ2lo?=
 =?utf-8?B?akZpS1BKeHMvK2sxTWlCYTRKd0h5UGxXU2RKRDV6ZXI1M2YzaktnSnF3MVRn?=
 =?utf-8?B?UXljR0tjZ01QRUF1NXdKaWxjM2NXSG5RSDVkM3Q1NGgzTmIzUW9GY25zd0xC?=
 =?utf-8?B?TG55eHFTVDhJdEZNL1cveTFOaG9jOFFxYnBOZEdjVnZ3M05KQURDL3RYSzhs?=
 =?utf-8?B?K3dTMEZtQnZycXk2QU5GMVNPazZQTytHQmdCdGt3cDcwdEdqZHlkejJtY1Ns?=
 =?utf-8?B?YndRd1FRUTZodVhPYm1JT1BoS1hEVUxNREF2ZDZsdW8rMVpySVc5VVEzaGVk?=
 =?utf-8?B?Q04zUlZCdXdHK1cySFRWRnF6NmVwUC9WQXNSUDRybk9HMWJ5aVNaYVVkZWlB?=
 =?utf-8?B?d3JIUHcyM0ZQb0NWLzJqdGhJWnExVERNRmRwUU52YlYzeWF1ZkFmVWQwVFk5?=
 =?utf-8?B?VEY3V0czRlRZaFQ0VWhNSTZhSkV3YWZ4VFRSQzhXMGJGNGp0ekJOZjN6ZGdi?=
 =?utf-8?B?WDhUSTg4bUVPeG1OenI1YXM5aEU0Q0doU0wwaWlXVzQrNmN3citqMjZSaUhP?=
 =?utf-8?B?RTVSQSszMnlkYmQ5YzF1cW1aMkpuTDNTbmRpTmFicWNwb052RWdSam9VTVBI?=
 =?utf-8?B?Q1RkM1pCNzJpRmltNXFPMk10Sm9iblhBamRrZkhSSzdFaUQ1V0Q3RUhIOEln?=
 =?utf-8?B?SHpWYk5FSUJyb0V4c2lnTU5LdXpjZDcwZEp1YWpMVmJ0d2pZNlJrN0lMQUJF?=
 =?utf-8?B?bmRGVlRHeXVhQVlPZzZ2QzJRQkJ5cm0xNzl6aGpBRFNyWVFrQlRUdkk3emll?=
 =?utf-8?Q?yi50HnI59us68P8I=3D?=
X-OriginatorOrg: advantech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dff0107a-e679-44d3-bbcc-08df547f8c57
X-MS-Exchange-CrossTenant-AuthSource: TY0PR02MB7150.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:31:30.4351 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: a77d40d9-dcba-4dda-b571-5f18e6da853f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mnXR7ectTSL931Vb1XxRm2YiN97m/0+llRns9zEFFxoQNIUdDIpX1k1jXwY6wn/kOyRlseXUjOLCOrg5KnQAdZadnQIid8Otz8Mf4WPh/MY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3PR02MB9395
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

Creating the core driver for Advantech EIO Multi-function device,
all other drivers depend on this.

This core driver provides register access and coordination for the EIO's
subdevices (GPIO, watchdog, hwmon, thermal, backlight, I2C).
This driver supports EIO-IS200, EIO-201, EIO-210 and EIO-211, these
devices are available in several of Advantech x86-based boards, and
provide several different interfaces like I2C, GPIO, Watchdog, Hardware
Monitoring, Thermal Control, and Backlight control.

Signed-off-by: Ramiro Oliveira <ramiro.oliveira@advantech.com>
---
 MAINTAINERS             |   6 +
 drivers/mfd/Kconfig     |  11 +
 drivers/mfd/Makefile    |   1 +
 drivers/mfd/eio_core.c  | 657 ++++++++++++++++++++++++++++++++++++++++++++++++
 include/linux/mfd/eio.h | 123 +++++++++
 5 files changed, 798 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ee1adff49523..2e38605883a2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -642,6 +642,12 @@ S:	Maintained
 F:	Documentation/scsi/advansys.rst
 F:	drivers/scsi/advansys.c
 
+ADVANTECH EIO DRIVER
+M:	Ramiro Oliveira <ramiro.oliveira@advantech.com>
+S:	Maintained
+F:	drivers/mfd/eio_core.c
+F:	include/linux/mfd/eio.h
+
 ADVANTECH SWBTN DRIVER
 M:	Andrea Ho <Andrea.Ho@advantech.com.tw>
 L:	platform-driver-x86@vger.kernel.org
diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 81b5cb566996..1e5045f28bf8 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -548,6 +548,17 @@ config MFD_DLN2
 	  etc. must be enabled in order to use the functionality of
 	  the device.
 
+config MFD_EIO
+	tristate "Advantech EIO core"
+	select ISA_BUS_API
+	select MFD_CORE
+	help
+	  This enables support for the Advantech EIO multi-function device.
+	  This core driver provides register access and coordination for the
+	  EIO's subdevices (GPIO, watchdog, hwmon, thermal, backlight, I2C).
+	  This driver supports EIO-IS200, EIO-201, EIO-210 and EIO-211.
+
+
 config MFD_ENE_KB3930
 	tristate "ENE KB3930 Embedded Controller support"
 	depends on I2C
diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
index 0697f8bbb65f..14a68cef67a4 100644
--- a/drivers/mfd/Makefile
+++ b/drivers/mfd/Makefile
@@ -20,6 +20,7 @@ obj-$(CONFIG_MFD_CROS_EC_DEV)	+= cros_ec_dev.o
 obj-$(CONFIG_MFD_CS42L43)	+= cs42l43.o
 obj-$(CONFIG_MFD_CS42L43_I2C)	+= cs42l43-i2c.o
 obj-$(CONFIG_MFD_CS42L43_SDW)	+= cs42l43-sdw.o
+obj-$(CONFIG_MFD_EIO)		+= eio_core.o
 obj-$(CONFIG_MFD_ENE_KB3930)	+= ene-kb3930.o
 obj-$(CONFIG_MFD_EXYNOS_LPASS)	+= exynos-lpass.o
 obj-$(CONFIG_MFD_GATEWORKS_GSC)	+= gateworks-gsc.o
diff --git a/drivers/mfd/eio_core.c b/drivers/mfd/eio_core.c
new file mode 100644
index 000000000000..c81cbba6f918
--- /dev/null
+++ b/drivers/mfd/eio_core.c
@@ -0,0 +1,657 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Advantech Embedded Controller base Driver
+ *
+ * This driver provides an interface to access the EIO Series EC
+ * firmware via its own Power Management Channel (PMC) for subdrivers:
+ *
+ * A system may have one or two independent EIO devices.
+ *
+ * Copyright (C) 2025 Advantech Co., Ltd.
+ */
+
+#include <linux/delay.h>
+#include <linux/isa.h>
+#include <linux/mfd/core.h>
+#include <linux/mfd/eio.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/regmap.h>
+#include <linux/sysfs.h>
+#include <linux/time.h>
+#include <linux/uaccess.h>
+#include <linux/unaligned.h>
+
+#define DEFAULT_TIMEOUT 5000
+#define SLEEP_MAX	200
+#define NUM_EC		1
+
+struct eio_dev_port {
+	u16 idx_port;
+	u16 data_port;
+};
+
+static struct eio_dev_port pnp_port[] = {
+	{ .idx_port = EIO_PNP_INDEX, .data_port = EIO_PNP_DATA },
+	{ .idx_port = EIO_SUB_PNP_INDEX, .data_port = EIO_SUB_PNP_DATA },
+};
+
+static const struct mfd_cell eio_devs[] = {
+	MFD_CELL_NAME("eio_wdt"),
+	MFD_CELL_NAME("gpio_eio"),
+	MFD_CELL_NAME("eio_hwmon"),
+	MFD_CELL_NAME("i2c_eio"),
+	MFD_CELL_NAME("eio_thermal"),
+	MFD_CELL_NAME("eio_fan"),
+	MFD_CELL_NAME("eio_bl"),
+};
+
+static const struct regmap_range eio_range[] = {
+	regmap_reg_range(EIO_PNP_INDEX, EIO_PNP_DATA),
+	regmap_reg_range(EIO_SUB_PNP_INDEX, EIO_SUB_PNP_DATA),
+	regmap_reg_range(0x200, 0x3FF),
+};
+
+static const struct regmap_access_table volatile_regs = {
+	.yes_ranges = eio_range,
+	.n_yes_ranges = ARRAY_SIZE(eio_range),
+};
+
+static const struct regmap_config pnp_regmap_config = {
+	.name = "eio_core",
+	.reg_bits = 16,
+	.val_bits = 8,
+	.volatile_table = &volatile_regs,
+	.io_port = true,
+	.cache_type = REGCACHE_NONE,
+};
+
+static struct {
+	char name[32];
+	int cmd;
+	int ctrl;
+	int dev;
+	int size;
+	enum {
+		HEX,
+		NUMBER,
+		PNP_ID,
+	} type;
+} attrs[] = {
+	{ "board_name", 0x53, 0x10, 0, 16 },
+	{ "board_serial", 0x53, 0x1F, 0, 16 },
+	{ "board_manufacturer", 0x53, 0x11, 0, 16 },
+	{ "board_id", 0x53, 0x1E, 0, 4 },
+	{ "firmware_version", 0x53, 0x21, 0, 4 },
+	{ "firmware_name", 0x53, 0x22, 0, 16 },
+	{ "firmware_build", 0x53, 0x23, 0, 26 },
+	{ "firmware_date", 0x53, 0x24, 0, 16 },
+	{ "chip_id", 0x53, 0x12, 0, 12 },
+	{ "chip_detect", 0x53, 0x15, 0, 12 },
+	{ "platform_type", 0x53, 0x13, 0, 16 },
+	{ "platform_revision", 0x53, 0x04, 0x44, 4 },
+	{ "eapi_version", 0x53, 0x04, 0x64, 4 },
+	{ "eapi_id", 0x53, 0x31, 0, 4 },
+	{ "boot_count", 0x55, 0x10, 0, 4, NUMBER },
+	{ "powerup_hour", 0x55, 0x11, 0, 4, NUMBER },
+	{ "pnp_id", 0x53, 0x04, 0x68, 4, PNP_ID },
+};
+
+static ssize_t info_show(struct device *dev, struct device_attribute *attr, char *buf)
+{
+	uint i;
+
+	for (i = 0; i < ARRAY_SIZE(attrs); i++) {
+		int ret;
+		char str[32] = "";
+		int val;
+
+		struct pmc_op op = {
+			.cmd = attrs[i].cmd,
+			.control = attrs[i].ctrl,
+			.device_id = attrs[i].dev,
+			.payload = (u8 *)str,
+			.size = attrs[i].size,
+		};
+
+		if (strcmp(attr->attr.name, attrs[i].name))
+			continue;
+
+		ret = eio_core_pmc_operation(dev, &op);
+		if (ret)
+			return ret;
+
+		if (attrs[i].size != 4)
+			return sysfs_emit(buf, "%s\n", str);
+
+		val = get_unaligned_le32(str);
+
+		if (attrs[i].type == HEX)
+			return sysfs_emit(buf, "0x%08X\n", val);
+
+		if (attrs[i].type == NUMBER)
+			return sysfs_emit(buf, "%d\n", val);
+
+		if (attrs[i].type == PNP_ID)
+			return sysfs_emit(buf, "%c%c%c, %X\n",
+				(val >> 14 & 0x3F) + 0x40,
+				((val >> 9 & 0x18) | (val >> 25 & 0x07)) + 0x40,
+				(val >> 20 & 0x1F) + 0x40,
+				val & 0xFFF);
+	}
+
+	return -EINVAL;
+}
+
+
+PMC_DEVICE_ATTR_RO(board_name);
+PMC_DEVICE_ATTR_RO(board_serial);
+PMC_DEVICE_ATTR_RO(board_manufacturer);
+PMC_DEVICE_ATTR_RO(firmware_name);
+PMC_DEVICE_ATTR_RO(firmware_version);
+PMC_DEVICE_ATTR_RO(firmware_build);
+PMC_DEVICE_ATTR_RO(firmware_date);
+PMC_DEVICE_ATTR_RO(chip_id);
+PMC_DEVICE_ATTR_RO(chip_detect);
+PMC_DEVICE_ATTR_RO(platform_type);
+PMC_DEVICE_ATTR_RO(platform_revision);
+PMC_DEVICE_ATTR_RO(board_id);
+PMC_DEVICE_ATTR_RO(eapi_version);
+PMC_DEVICE_ATTR_RO(eapi_id);
+PMC_DEVICE_ATTR_RO(boot_count);
+PMC_DEVICE_ATTR_RO(powerup_hour);
+PMC_DEVICE_ATTR_RO(pnp_id);
+
+static struct attribute *pmc_attrs[] = {
+	&dev_attr_board_name.attr,
+	&dev_attr_board_serial.attr,
+	&dev_attr_board_manufacturer.attr,
+	&dev_attr_firmware_name.attr,
+	&dev_attr_firmware_version.attr,
+	&dev_attr_firmware_build.attr,
+	&dev_attr_firmware_date.attr,
+	&dev_attr_chip_id.attr,
+	&dev_attr_chip_detect.attr,
+	&dev_attr_platform_type.attr,
+	&dev_attr_platform_revision.attr,
+	&dev_attr_board_id.attr,
+	&dev_attr_eapi_version.attr,
+	&dev_attr_eapi_id.attr,
+	&dev_attr_boot_count.attr,
+	&dev_attr_powerup_hour.attr,
+	&dev_attr_pnp_id.attr,
+	NULL
+};
+
+ATTRIBUTE_GROUPS(pmc);
+
+static int eio_pnp_read(struct device *dev, struct eio_dev_port *port, u8 idx, unsigned int *val)
+{
+	struct eio_dev *eio = dev_get_drvdata(dev);
+	int ret;
+
+	ret = regmap_write(eio->map, port->idx_port, idx);
+	if (ret) {
+		dev_err(dev, "Error port write 0x%X\n", port->idx_port);
+		return ret;
+	}
+
+	ret = regmap_read(eio->map, port->data_port, val);
+	if (ret)
+		dev_err(dev, "Error port read 0x%X\n", port->data_port);
+
+	return ret;
+}
+
+static int eio_pnp_write(struct device *dev, struct eio_dev_port *port, u8 idx, u8 data)
+{
+	struct eio_dev *eio = dev_get_drvdata(dev);
+	int ret;
+
+	ret = regmap_write(eio->map, port->idx_port, idx);
+	if (ret) {
+		dev_err(dev, "Error port write 0x%X %X\n", port->idx_port, port->data_port);
+		return ret;
+	}
+
+	ret = regmap_write(eio->map, port->data_port, data);
+	if (ret)
+		dev_err(dev, "Error port write 0x%X %X\n", port->idx_port, port->data_port);
+
+	return ret;
+}
+
+static int eio_unlock_port(struct device *dev, struct eio_dev_port *port)
+{
+	struct eio_dev *eio = dev_get_drvdata(dev);
+	int ret;
+
+	/* Write 0x87 to index port twice to unlock IO port */
+	ret = regmap_write(eio->map, port->idx_port, EIO_EXT_MODE_ENTER);
+	if (ret) {
+		dev_err(dev, "Error entering PNP mode on 0x%X: %d\n", port->idx_port, ret);
+		return ret;
+	}
+
+	ret = regmap_write(eio->map, port->idx_port, EIO_EXT_MODE_ENTER);
+	if (ret)
+		dev_err(dev, "Error entering PNP mode on 0x%X: %d\n", port->idx_port, ret);
+
+	return ret;
+}
+
+static int eio_lock_port(struct device *dev, struct eio_dev_port *port)
+{
+	struct eio_dev *eio = dev_get_drvdata(dev);
+	int ret;
+	/* Write 0xAA to index port once to lock IO port */
+	ret = regmap_write(eio->map, port->idx_port, EIO_EXT_MODE_EXIT);
+	if (ret)
+		dev_err(dev, "Error port write 0x%X\n", port->idx_port);
+
+	return ret;
+}
+
+static int pmc_write_data(struct device *dev, int id, u8 value)
+{
+	struct eio_dev *eio = dev_get_drvdata(dev);
+	int ret;
+
+	ret = eio_core_pmc_wait(dev, id, PMC_WAIT_INPUT);
+	if (ret)
+		return ret;
+
+	ret = regmap_write(eio->map, eio->pmc[id].data, value);
+	if (ret)
+		dev_err(dev, "Error PMC write %X:%X\n",
+			eio->pmc[id].data, value);
+
+	return ret;
+}
+
+static int pmc_write_cmd(struct device *dev, int id, u8 value)
+{
+	struct eio_dev *eio = dev_get_drvdata(dev);
+	int ret;
+
+	ret = eio_core_pmc_wait(dev, id, PMC_WAIT_INPUT);
+	if (ret)
+		return ret;
+
+	ret = regmap_write(eio->map, eio->pmc[id].cmd, value);
+	if (ret)
+		dev_err(dev, "Error PMC write %X:%X\n",
+			eio->pmc[id].cmd, value);
+
+	return ret;
+}
+
+static int pmc_read_data(struct device *dev, int id, u8 *value)
+{
+	struct eio_dev *eio = dev_get_drvdata(dev);
+	unsigned int val;
+	int ret;
+
+	ret = eio_core_pmc_wait(dev, id, PMC_WAIT_OUTPUT);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(eio->map, eio->pmc[id].data, &val);
+	if (ret)
+		dev_err(dev, "Error PMC read %X\n", eio->pmc[id].data);
+	else
+		*value = (u8)(val & 0xFF);
+
+	return ret;
+}
+
+static int pmc_read_status(struct device *dev, int id)
+{
+	struct eio_dev *eio = dev_get_drvdata(dev);
+	unsigned int val;
+
+	if (regmap_read(eio->map, eio->pmc[id].status, &val)) {
+		dev_err(dev, "Error PMC read %X\n",
+			eio->pmc[id].status);
+		return 0;
+	}
+
+	return val;
+}
+
+static void pmc_clear(struct device *dev, int id)
+{
+	struct eio_dev *eio = dev_get_drvdata(dev);
+	unsigned int val;
+
+	/* Check if input buffer blocked */
+	if ((pmc_read_status(dev, id) & EIO_PMC_STATUS_IBF) == 0)
+		return;
+
+	/* Read out previous garbage */
+	if (regmap_read(eio->map, eio->pmc[id].data, &val))
+		dev_err(dev, "Error pmc clear\n");
+
+	usleep_range(10, 100);
+}
+
+int eio_core_pmc_wait(struct device *dev, int id, enum eio_pmc_wait wait)
+{
+	struct eio_dev *eio = dev_get_drvdata(dev);
+	uint val;
+	int timeout = DEFAULT_TIMEOUT;
+
+	if (wait == PMC_WAIT_INPUT)
+		return regmap_read_poll_timeout(eio->map, eio->pmc[id].status,
+						val, (val & EIO_PMC_STATUS_IBF) == 0,
+						SLEEP_MAX, timeout);
+	return regmap_read_poll_timeout(eio->map,
+					eio->pmc[id].status, val,
+					(val & EIO_PMC_STATUS_OBF) != 0,
+					SLEEP_MAX, timeout);
+}
+EXPORT_SYMBOL_GPL(eio_core_pmc_wait);
+
+int eio_core_pmc_operation(struct device *dev, struct pmc_op *op)
+{
+	struct eio_dev *eio = dev_get_drvdata(dev);
+	u8 i;
+	int ret;
+	bool reading = op->cmd & EIO_FLAG_PMC_READ;
+
+	mutex_lock(&eio->mutex);
+
+	pmc_clear(dev, op->chip);
+
+	ret = pmc_write_cmd(dev, op->chip, op->cmd);
+	if (ret)
+		goto err;
+
+	ret = pmc_write_data(dev, op->chip, op->control);
+	if (ret)
+		goto err;
+
+	ret = pmc_write_data(dev, op->chip, op->device_id);
+	if (ret)
+		goto err;
+
+	ret = pmc_write_data(dev, op->chip, op->size);
+	if (ret)
+		goto err;
+
+	for (i = 0; i < op->size; i++) {
+		if (reading)
+			ret = pmc_read_data(dev, op->chip, &op->payload[i]);
+		else
+			ret = pmc_write_data(dev, op->chip, op->payload[i]);
+
+		if (ret)
+			break;
+	}
+
+err:
+	mutex_unlock(&eio->mutex);
+	if (ret)
+		return ret;
+	return 0;
+
+}
+EXPORT_SYMBOL_GPL(eio_core_pmc_operation);
+
+static int get_pmc_port(struct device *dev, int id,
+			struct eio_dev_port *port)
+{
+	struct eio_dev *eio = dev_get_drvdata(dev);
+	struct _pmc_port *pmc = &eio->pmc[id];
+	int ret;
+	unsigned int high, low;
+
+	ret = eio_unlock_port(dev, port);
+	if (ret)
+		return ret;
+
+	/* Switch to PMC device page */
+	ret = eio_pnp_write(dev, port, EIO_LDN, EIO_LDN_PMC1);
+	if (ret)
+		return ret;
+
+	/* Active this device */
+	ret = eio_pnp_write(dev, port, EIO_LDAR, EIO_LDAR_LDACT);
+	if (ret)
+		return ret;
+
+	/* Get PMC data port */
+	ret = eio_pnp_read(dev, port, EIO_IOBA0H, &high);
+	if (ret)
+		return ret;
+	ret = eio_pnp_read(dev, port, EIO_IOBA0L, &low);
+	if (ret)
+		return ret;
+	pmc->data = (high << 8) | low;
+
+	/* Get PMC cmd */
+	ret = eio_pnp_read(dev, port, EIO_IOBA1H, &high);
+	if (ret)
+		return ret;
+	ret = eio_pnp_read(dev, port, EIO_IOBA1L, &low);
+	if (ret)
+		return ret;
+	pmc->cmd = (high << 8) | low;
+
+	/* Disable IRQ */
+	ret = eio_pnp_write(dev, port, EIO_IRQCTRL, 0);
+	if (ret)
+		return ret;
+
+	ret = eio_lock_port(dev, port);
+	if (ret)
+		return ret;
+
+	/* Make sure IO ports are not occupied */
+	if (!devm_request_region(dev, pmc->data, 2, KBUILD_MODNAME)) {
+		dev_err(dev, "Request region %X error\n", pmc->data);
+		return -EBUSY;
+	}
+	if (!devm_request_region(dev, pmc->cmd, 2, KBUILD_MODNAME)) {
+		dev_err(dev, "Request region %X error\n", pmc->data);
+		return -EBUSY;
+	}
+
+	return 0;
+}
+
+static int eio_init(struct device *dev)
+{
+	struct eio_dev *eio = dev_get_drvdata(dev);
+	u16 chip_id;
+	unsigned int msb, lsb;
+	int tmp;
+	int ret = -ENOMEM;
+	int valid_chip = 0;
+
+	for (int chip = 0; chip < ARRAY_SIZE(pnp_port); chip++) {
+		struct eio_dev_port *port = pnp_port + chip;
+
+		if (!devm_request_region(dev, pnp_port[chip].idx_port,
+					 pnp_port[chip].data_port - pnp_port[chip].idx_port + 1,
+					 KBUILD_MODNAME))
+			continue;
+
+		ret = eio_unlock_port(dev, port);
+		if (ret)
+			return ret;
+
+		ret = eio_pnp_read(dev, port, EIO_CHIPID1, &msb);
+		if (ret)
+			return ret;
+
+		ret = eio_pnp_read(dev, port, EIO_CHIPID2, &lsb);
+		if (ret)
+			return ret;
+
+		chip_id = (msb << 8) | lsb;
+
+		if (chip_id != EIO200_CHIPID && chip_id != EIO201_211_CHIPID) {
+			dev_dbg(dev, "Chip %u version not supported!", chip);
+
+			ret = eio_lock_port(dev, port);
+			if (ret)
+				return ret;
+
+			continue;
+		}
+		valid_chip++;
+
+		/* Turn on the enable flag */
+		ret = eio_pnp_read(dev, port, EIO_SIOCTRL, &tmp);
+		if (ret)
+			return ret;
+
+		tmp |= EIO_SIOCTRL_SIOEN;
+
+		ret = eio_pnp_write(dev, port, EIO_SIOCTRL, tmp);
+		if (ret)
+			return ret;
+
+		ret = eio_lock_port(dev, port);
+		if (ret)
+			return ret;
+
+		ret = get_pmc_port(dev, chip, port);
+		if (ret)
+			return ret;
+
+		if (chip == 0)
+			eio->flag |= EIO_F_CHIP_EXIST;
+		else
+			eio->flag |= EIO_F_SUB_CHIP_EXIST;
+	}
+
+	if (!valid_chip)
+		ret = -ENODEV;
+	return ret;
+}
+
+static int acpi_ram_access(struct device *dev, uint8_t offset, uint8_t *value)
+{
+	int ret;
+	struct eio_dev *eio = dev_get_drvdata(dev);
+
+	/* We only store information on primary EC */
+	int chip = 0;
+
+	mutex_lock(&eio->mutex);
+
+	pmc_clear(dev, chip);
+
+	ret = pmc_write_cmd(dev, chip, EIO_PMC_CMD_ACPIRAM_READ);
+	if (ret)
+		goto err;
+
+	ret = pmc_write_data(dev, chip, offset);
+	if (ret)
+		goto err;
+
+	ret = pmc_write_data(dev, chip, sizeof(*value));
+	if (ret)
+		goto err;
+
+	ret = pmc_read_data(dev, chip, value);
+	if (ret)
+		goto err;
+
+err:
+	mutex_unlock(&eio->mutex);
+	return ret;
+}
+
+static int firmware_code_base(struct device *dev)
+{
+	struct eio_dev *eio = dev_get_drvdata(dev);
+	u8 ic_vendor, ic_code, code_base;
+	int ret;
+
+	ret = acpi_ram_access(dev, EIO_ACPIRAM_ICVENDOR, &ic_vendor);
+	if (ret)
+		return ret;
+
+	ret = acpi_ram_access(dev, EIO_ACPIRAM_ICCODE, &ic_code);
+	if (ret)
+		return ret;
+
+	ret = acpi_ram_access(dev, EIO_ACPIRAM_CODEBASE, &code_base);
+	if (ret)
+		return ret;
+
+	if (ic_vendor != 'R')
+		return -ENODEV;
+
+	if (ic_code != EIO200_ICCODE && ic_code != EIO201_ICCODE &&
+	    ic_code != EIO211_ICCODE)
+		goto err;
+
+	if (code_base == EIO_ACPIRAM_CODEBASE_NEW) {
+		eio->flag |= EIO_F_NEW_CODE_BASE;
+		return 0;
+	}
+
+err:
+	dev_err(dev, "Codebase check fail: vendor: 0x%X, code: 0x%X, base: 0x%X\n",
+		ic_vendor, ic_code, code_base);
+	return -ENODEV;
+}
+
+static int eio_probe(struct device *dev, unsigned int id)
+{
+	int ret = 0;
+	struct eio_dev *eio;
+	void __iomem *iomem;
+
+	eio = devm_kzalloc(dev, sizeof(*eio), GFP_KERNEL);
+	if (!eio)
+		return -ENOMEM;
+
+	eio->dev = dev;
+	mutex_init(&eio->mutex);
+
+	iomem = devm_ioport_map(dev, 0, EIO_SUB_PNP_DATA + 1);
+	if (IS_ERR(iomem))
+		return PTR_ERR(iomem);
+
+	eio->map = devm_regmap_init_mmio(dev, iomem, &pnp_regmap_config);
+	if (IS_ERR(eio->map))
+		return PTR_ERR(eio->map);
+
+	dev_set_drvdata(dev, eio);
+
+	if (eio_init(dev))
+		return -ENODEV;
+
+	ret = firmware_code_base(dev);
+	if (ret) {
+		dev_err(dev, "Chip code base check fail\n");
+		return ret;
+	}
+
+	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO,
+				   eio_devs, ARRAY_SIZE(eio_devs),
+				   NULL, 0, NULL);
+	if (ret)
+		dev_err(dev, "Cannot register child devices (error = %d)\n", ret);
+
+	return ret;
+}
+
+static struct isa_driver eio_driver = {
+	.probe    = eio_probe,
+	.driver = {
+		.name = "eio_core",
+		.dev_groups = pmc_groups,
+	},
+};
+module_isa_driver(eio_driver, NUM_EC);
+
+MODULE_AUTHOR("Wenkai Chung <wenkai.chung@advantech.com.tw>");
+MODULE_AUTHOR("Ramiro Oliveira <ramiro.oliveira@advantech.com>");
+MODULE_DESCRIPTION("Advantech EIO series EC core driver");
+MODULE_LICENSE("GPL");
diff --git a/include/linux/mfd/eio.h b/include/linux/mfd/eio.h
new file mode 100644
index 000000000000..366c6331d7a4
--- /dev/null
+++ b/include/linux/mfd/eio.h
@@ -0,0 +1,123 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2025 Advantech Co., Ltd.
+ */
+
+#ifndef _MFD_EIO_H_
+#define _MFD_EIO_H_
+
+#include <linux/io.h>
+#include <linux/regmap.h>
+
+/* CHIP ID versions */
+#define EIO_CHIPID1		0x20
+#define EIO_CHIPID2		0x21
+#define EIO_CHIPVER		0x22
+#define EIO_SIOCTRL		0x23
+#define EIO_SIOCTRL_SIOEN	BIT(0)
+#define EIO_SIOCTRL_SWRST	BIT(1)
+#define EIO_IRQCTRL		0x70
+#define EIO200_CHIPID		0x9610
+#define EIO201_211_CHIPID	0x9620
+#define EIO200_ICCODE		0x10
+#define EIO201_ICCODE		0x20
+#define EIO211_ICCODE		0x21
+
+/* LPC PNP */
+#define EIO_PNP_INDEX		0x299
+#define EIO_PNP_DATA		0x29A
+#define EIO_SUB_PNP_INDEX	0x499
+#define EIO_SUB_PNP_DATA	0x49A
+#define EIO_EXT_MODE_ENTER	0x87
+#define EIO_EXT_MODE_EXIT	0xAA
+
+/* LPC LDN */
+#define EIO_LDN			0x07
+#define EIO_LDN_PMC0		0x0C
+#define EIO_LDN_PMC1		0x0D
+
+/* PMC registers */
+#define EIO_PMC_STATUS_IBF	BIT(1)
+#define EIO_PMC_STATUS_OBF	BIT(0)
+#define EIO_LDAR		0x30
+#define EIO_LDAR_LDACT		BIT(0)
+#define EIO_IOBA0H		0x60
+#define EIO_IOBA0L		0x61
+#define EIO_IOBA1H		0x62
+#define EIO_IOBA1L		0x63
+#define EIO_FLAG_PMC_READ	BIT(0)
+
+/* PMC command list */
+#define EIO_PMC_CMD_ACPIRAM_READ	0x31
+#define EIO_PMC_CMD_CFG_SAVE		0x56
+
+/* OLD PMC */
+#define EIO_PMC_NO_INDEX	0xFF
+
+/* ACPI RAM Address Table */
+#define EIO_ACPIRAM_VERSIONSECTION	(0xFA)
+#define EIO_ACPIRAM_ICVENDOR		(EIO_ACPIRAM_VERSIONSECTION + 0x00)
+#define EIO_ACPIRAM_ICCODE		(EIO_ACPIRAM_VERSIONSECTION + 0x01)
+#define EIO_ACPIRAM_CODEBASE		(EIO_ACPIRAM_VERSIONSECTION + 0x02)
+
+#define EIO_ACPIRAM_CODEBASE_NEW	BIT(7)
+
+/* Firmware */
+#define EIO_F_SUB_NEW_CODE_BASE	BIT(6)
+#define EIO_F_SUB_CHANGED	BIT(7)
+#define EIO_F_NEW_CODE_BASE	BIT(8)
+#define EIO_F_CHANGED		BIT(9)
+#define EIO_F_SUB_CHIP_EXIST	BIT(30)
+#define EIO_F_CHIP_EXIST	BIT(31)
+
+/* Others */
+#define EIO_EC_NUM	2
+
+struct _pmc_port {
+	union {
+		u16 cmd;
+		u16 status;
+	};
+	u16 data;
+};
+
+struct pmc_op {
+	u8  cmd;
+	u8  control;
+	u8  device_id;
+	u8  size;
+	u8  *payload;
+	u8  chip;
+};
+
+enum eio_rw_operation {
+	OPERATION_READ,
+	OPERATION_WRITE,
+};
+
+struct eio_dev {
+	struct device *dev;
+	struct regmap *map;
+	struct mutex mutex; /* Protects PMC command access */
+	struct _pmc_port pmc[EIO_EC_NUM];
+	u32 flag;
+};
+
+int eio_core_pmc_operation(struct device *dev, struct pmc_op *operation);
+
+enum eio_pmc_wait {
+	PMC_WAIT_INPUT,
+	PMC_WAIT_OUTPUT,
+};
+
+int eio_core_pmc_wait(struct device *dev, int id, enum eio_pmc_wait wait);
+
+#define PMC_DEVICE_ATTR_RO(_name)                                             \
+	static ssize_t _name##_show(struct device *dev,                       \
+				    struct device_attribute *attr, char *buf) \
+	{                                                                     \
+		return info_show(dev, attr, buf);                             \
+	}                                                                     \
+	static DEVICE_ATTR_RO(_name)
+
+#endif

-- 
2.43.0

