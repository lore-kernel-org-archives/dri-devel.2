Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD2D606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=advantech.com header.i=@advantech.com header.a=rsa-sha256 header.s=selector2 header.b=xUbtJ5ZY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A561B10E351;
	Mon,  7 Dec 2026 16:31:55 +0000 (UTC)
Received: from OS8PR02CU002.outbound.protection.outlook.com
 (mail-japanwestazon11022094.outbound.protection.outlook.com [40.107.75.94])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F413910F4B3
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:31:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wiZDFRGXwwu0iiZhSiRnEKwxFDp8txYtslYV81Eh+EHGBUU24dOvX8Q2WVZSANetIa+SyQGkc9dWhpRgcqmKBlPM3H0nPJR5WZyYKkn+oTqF1Xreoz2n41liO9aGyfttxPOrLaVgUb9+N6KEcgPZ/wo2HVQ76G7DE4f0EfXg+81lOwfgpGGBeJt0SXg0e/oo+3HqCOkH4Txou4XVTTeYI4em1HPjNk5wzjQ9gJwOW53ULb/CZOTgOiGkuwmfgAa7r48v0SULRlXpZ6fVvCEQzdL2wRHROkqOmbD8RPGSk8Hl0tuwfN+yjII+0UzICdVVOvMCJ40yUz8PPxoLJe0Chg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SB8glSM82y0ohSF4vPgiLA4fNQNI+8nC9temUA0APAE=;
 b=uv8g9oAGSBQE1KQNLiqIwaiub+JslMcwQ0hODLBID7Ri5LS8CdaQCX5iok9ZwfDTi8xV8/EORulQ/8I3CTxm3EzJQe8lDLQMoJ9/S6A9Xes4ow1oEbnEn44Ffp5u+EwcxftWNlhznkBTEVbadXpbiW+uWj50gAsF+SAvP+1cuhhGv5ZKW4F259I9KZX1S46rCuKpFvn6bPDJii0/42vyCEE2l9qdBsnYqJ6mkh4QAlKwkyUfUtkLsQtJzHvYkBlUlpYkJ1TbwB6NHL3NCTV1QzQV7uuaQTzZySrv9rzPp1ukkcsoxH4sPhS8Ly3o1pdapH9hqNwi+uGK0ggA+nPjew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=advantech.de; dmarc=pass action=none header.from=advantech.com; 
 dkim=pass header.d=advantech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=advantech.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SB8glSM82y0ohSF4vPgiLA4fNQNI+8nC9temUA0APAE=;
 b=xUbtJ5ZYshNE8EUuyzmpRI+2rKdJgWqjvoHqOSFnT5nISA+hrIkPI6Ey3Q289l9OW3y4fpFKLnjR+KycCGaxYPiU3nrwa83b890tB1sc8dcvWxIOo0BVHa8QluaM5p0jkL/pw1YR0Rg0UUM2rrFjMwAT+y2pJ9Pv0j+5gWUUyIdC4pO3eOx6Bh0eroUbDOWbKV9DQYuPv+WbU43jgtaadHTybFlsu3xNH2K3mcZGkwUVTv/fw67PowCGJ5HzZGmbvp3OmYKQm8aFKrN7sNdv376FYNBrTSoBjwGXlxBA4wjZ6Usnbk5FbpxSgjAv5pNb+7qitxEDitaYRqwIFKD+0A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=advantech.com;
Received: from TY0PR02MB7150.apcprd02.prod.outlook.com (2603:1096:405:8::9) by
 TYZPR02MB6749.apcprd02.prod.outlook.com with HTTP via P2P;
 Mon, 7 Dec 2026 16:31:44 +0000
Received: from TY0PR02MB7150.apcprd02.prod.outlook.com
 ([fe80::b4a4:8ef5:d8f0:169b]) by TY0PR02MB7150.apcprd02.prod.outlook.com
 ([fe80::b4a4:8ef5:d8f0:169b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:31:43 +0000
From: Ramiro Oliveira <ramiro.oliveira@advantech.com>
Date: Mon, 07 Dec 2026 17:31:04 +0100
Subject: [PATCH v3 3/6] hwmon: add Advantech EIO Hardware Monitor driver
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-upstream-v3-v3-3-edf087ac8ae3@advantech.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=30924;
 i=ramiro.oliveira@advantech.com; h=from:subject:message-id;
 bh=sEcJ055M+B0Y4DgOWr2gii64gZW7QBH+j7DIs8aMM+Y=;
 b=owEB7QES/pANAwAKAc7t0Ke8vbAJAcsmYgBrFt9V7kokdDRirB0y/JR4/s4+p8w1KLxB9E350
 jPKJkkE3OGJAbMEAAEKAB0WIQS1Nkng0ZvJmBKh6GLO7dCnvL2wCQUCaxbfVQAKCRDO7dCnvL2w
 CZ5rDACDM80d/H3M6QG5zUR1DOOJL+wAuD9blnSz5AFwEZb2BpYKnY04PT9nj6nLjIIKAvOj0HR
 SM5/wZbbEsslkfetXKFeRahHOKrHAhJ9um5JbApSeSDyCC1Ih/L42X8s6PXY1cuHbTVnaYaJuNh
 BLjr7PyJdPBgwJd4j8G4YRiiJPDwpEVlxX2zAR3rNijTqLycvKmlS9J+Td9RO7WI1M7YYqKsrST
 DPTN6bbTL7X3Q8cxoSb0M7+GNZmrsbyxY+RtunL766+eStAKsIjRaCJq7WXhvFKNi97CsLaMLzA
 POkXe3cobnuwFQiKnssf6jhZcdS5f7CA1v95xMCQCSsusk421sruHUEljNQBz733OR3UoFb9T79
 REGWSEuDTvrQmzL5NgFHuZ+zQwS/WIY37QZn1mm4lK5Ow5qlnbKFourZ6w0ABC9C3wYxAev7Xw/
 z9BsjEJwbqoPMjorQHiyTrA0PJnQQTZXJ1WjUb/vr+0/FkPmDf81SR+/Bm3F1FDH2eLa8=
X-Developer-Key: i=ramiro.oliveira@advantech.com; a=openpgp;
 fpr=B53649E0D19BC99812A1E862CEEDD0A7BCBDB009
X-ClientProxiedBy: FR4P281CA0179.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b7::9) To TY0PR02MB7150.apcprd02.prod.outlook.com
 (2603:1096:405:8::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TY0PR02MB7150:EE_|TYZPR02MB6749:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2f33a178-61db-486c-a94e-eee6265a4320
request-id: 931f9793-d922-4418-1a5f-08df547f942d
X-MS-Office365-Filtering-Correlation-Id: 931f9793-d922-4418-1a5f-08df547f942d
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|52116014|376014|7416014|22082099003|18002099003|55112099003|261022105027099003|38350700014|10067099003|56012099006|261026140227099003|261028144727099003|261021123027099003|261022113327099003|261021121427099003|261021135927099003|261022075727099003|261102123227099003|261026121527099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: QM7UhHKoKSohnkR2s2xX1udV1JkrPSnteeDNn9BlnTML+pG7Vrz4TX2bX0B6u6tmr9cBogpS0G2BH6bMPlc/4GGVNewfjG6MI1o8N1I39T8gK6htDyIChsIZk84W0Zo51fR7dvsZLMESI96kcb/sOnFS1/4ai1vjyqZ201zuzFzB64ivjA+p6SgQ4s6B6iqbvY3aGMh4xn1vJy9Mj0y2t5W6Q1HdFNe98c2C1K4ibT+GE9cpNaiQSgmyGnFpeWNZD2xXXaIiiW1wjwQ8As/G7y4HDhGdShF58TIP7csEWjPlyrBBAhPhNNe9ziKE0D14sZBsu/aw6uit8ssnNrsqwY/OEEZ/0JgptwlYEls2HsVHZVUAJgDqfcCFPXiUoGxdRVf52liGfbJ5ikylXvR28J7LcyGzIh6TormcKz9qTsOUeflhPGYGS1lzD6UkzZU/cuBya6m1hyKcM+ytksp4f2Xtw4lSGKnl9uZMu49LfbuiIpS4DMJLd/LPbvD/g03Bi1M8LiKogTbwEwDKUU5nm0XpHsCA+cEuBLa7DEpEbVYb3rkrO1cpMd7+ow/ec8mBsANJvEHoT0P4AC5h+nZLC9X76gGIIcbyYYgXsqWPJjUCyoud6kKZvYuNnBV1K+MxwD8XUsN5SafEM7JYZIP4Y20pzmqSDZRwfFbnbkb8C/z3tdQmc/CjOIlEiPGpDp3y8GYYMB6YAa6c9j2+3/NcPFoXb/1jDKb25SlQWicF1Hw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(7416014)(22082099003)(18002099003)(55112099003)(261022105027099003)(38350700014)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261021123027099003)(261022113327099003)(261021121427099003)(261021135927099003)(261022075727099003)(261102123227099003)(261026121527099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?enhvS2lwMEw2dnhveXNVTWNZckhLa05lWk9WbVEySk9aeDkxMHh3VzRGbXpU?=
 =?utf-8?B?SGVjSFA5S09nSGl3eXlNRXB6cmg1bXRyTEIzeE1TVTFGQ1BlUG92NjJCUmFZ?=
 =?utf-8?B?akNzZjVDYVBTWW1XLzNGRWxTV0pWV0NqZWZWNlRBd1N0enE1cmZFSmNhV3lG?=
 =?utf-8?B?Y29tZGdYamdraEF1MCtKWUlaeWM2UnR5OUluK1R1YzRTWndFOEtrRUR5Q0lx?=
 =?utf-8?B?L0VIdExKRlVQbFNXUStqS1Q0RGIzQVlBZ2U5S0NSa1hzc3dBMk9PYmE2akxN?=
 =?utf-8?B?dUpjc0UvS3ZJa0xsYi9WQ0V2NlEybmd2QVMxNHZlZnNrMVNSWlFKcnpaRjYw?=
 =?utf-8?B?cGRVUThkZzVwbGVGRHJNZTI4WHNnVTRKQy9yUXFnaUd1SnRocFA5KzV5LzRy?=
 =?utf-8?B?ZlVmZjlnQm1BYW5aUm9EMWpROXFhcXZKa2xHRGZDbHh4bWdPMjlFYkZid1pT?=
 =?utf-8?B?aXRBekNsTmpmZGpZbGlnNkZ0bTZWOHB2YTBxSGxoT3lCRzRvNitTQzFIVVJy?=
 =?utf-8?B?YkYwWXcwanp1aFlIT2NUaTE5T3ZJUEN5WUluMEVXZXF2S2hTUzVPUDh6MTcv?=
 =?utf-8?B?S2I5eXJIZnlLcy9NeXpKeGJ6KzJsOUR6SC9yaHdlNmxwUkhONGVpQVdVMHlN?=
 =?utf-8?B?K1FDaHlSWTVXVVBOZml0VE1wcWYzT3M3U0wzK0JiajJ5S1M4QWExdEN5MTcx?=
 =?utf-8?B?TUhVY3RCSFY3V2hzaWlNbzlReUMrNjlhSXZ5ZVFTZG9ZaVVjcTFqSEZMZGQ2?=
 =?utf-8?B?dWMyM1Z1Q21ERUNJYUVudXpZUW9MOTdkUzVHT0NseUpqZkxpR0dENFJCOEg5?=
 =?utf-8?B?V0tNR2FPN0xqK09rakhjMGE1U0YyYWpVajR3bnlQVVpiUEtTWTRUZ0RZRUov?=
 =?utf-8?B?UXd6U1JpWERXSzMwNjNKaFgvSmVvNGl3SG0rdkVoZ0pSY2g2ODAxMGt3dW1J?=
 =?utf-8?B?UWVrYlltaHM3MVVyVVVsbERGV3JoWk5qZkQ5QVRGVTByMVdjZHNwbzBydU1q?=
 =?utf-8?B?MDFQNE13OWZNMUV2QnJuZEFVazJtN1MwQWFIYUZ3MjJYU3NwMlFjU1RZODVv?=
 =?utf-8?B?bXE4TVRkbGJ6bVJuZ241ck5mTktjSnJlWnB2YTltajE4cjlEUVo2NWpFTjgr?=
 =?utf-8?B?K2JrQ3pBeEJRZzZlVEJHNVlYaFBVa1B0MWx1NFN6WmY1ckdnUG9PakpaU0Ey?=
 =?utf-8?B?enJ2ZUZ5anBFZkRWT0NOWWdMczY4cFUwWEMyWTRaMWVZUTQ0eDNpQTRKTTlr?=
 =?utf-8?B?T3d2bU1wdlI4aE1KdHBQT0JOUWNZdUxFZlp6bTJBMmpXeG1zQU85ejFQZDFD?=
 =?utf-8?B?SHJTaGM0dmtEYi9zOStpWGNNUmJGc2JwSG1Md2hBTDhZWDJjSWlVc3laNno0?=
 =?utf-8?B?dS9GMzNQbnpncEdNOW4rNWUyNjl5c0owTDg5dmNZTVNoRlZLVDVqanJXdlZm?=
 =?utf-8?B?SEUwSEg0YzNwN293Q2lJS2tvMlM0TnpabUlLaFVRTUVVNkhkMEpIRXZtaXpE?=
 =?utf-8?B?RlJZMDY0Qko3VHhxVXY0TU95dVJQVmVPVjI1cjdoanJmOFF5c3Q5WjVGUjEw?=
 =?utf-8?B?d09DRVZMM21Ndm52VEFFOFUzNTM4SkNsYSs4ZXVUcEVEQ3p3MVBza1UvRjNB?=
 =?utf-8?B?T3lHRmZkdkhQTHNpVHVXSTBNV0tiK0JkSTRwK1g5MjNXRnlMTDZqU1ZsRkRD?=
 =?utf-8?B?d3h2UjR5bVZRUzJwTmF3bnBRc0M4ZzRVTzdWK05PbUV5U2ljdk4xRUwrKzVr?=
 =?utf-8?B?K0t2NFdmcTlaVzFhWUViV3p2MDQraE1ZS2hSQlJpbXMralM5NEkzR0FtS2dw?=
 =?utf-8?B?NWx3R0Y2VFpwOGRzNERiV2JTMVFDZFVOMTUyR2ErME56RGpVQ1dnb0dhelF3?=
 =?utf-8?B?NHk4Wm04QXJCQllyazdUQktJOUdxck8xOTRvdVlzMnhmWDdVODlmRTVBVkVR?=
 =?utf-8?B?amxwdWFQUmREN3pDOHVKeHNzYkEvY1duOXl4QUZWU0xvS0VxMHdIeEVEWjcx?=
 =?utf-8?B?SkZvQjRJbVV4bXhtVUhnSXdveXVUSUpJZlVmRS9ZNkVDMDRDMlhpNWtyT0tN?=
 =?utf-8?B?eDkvSnpJai92MWEwWWlOMHdpU2hRQ3d0M0lMdDRITUhVd2J4QlFrUXF6YWlu?=
 =?utf-8?B?aHMrQm55T0p6aS9yZDNGL1RvTmVoMGRSTEw2eGwzbm9IanBkWitlVE1LaHdq?=
 =?utf-8?B?bnhVUkNZM2FEUk5jdm0rbnpyODJhL2ttRkRkd2IxV2NMR2c5MXg0UUdqM1hu?=
 =?utf-8?B?Y2drTlF2RzNHWXV2dEZSdmN5NEpETjd4WVlUQmpTMXRUbTR4a3pxOFNYanFZ?=
 =?utf-8?B?Y2ZJeXo4dWN0UksrcjB1d20zNG5aL2VXSzhXbmIyYXlZSjZ6SERHdWQ5WkdO?=
 =?utf-8?Q?ue0JO/vZibOeIqo8=3D?=
X-OriginatorOrg: advantech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 931f9793-d922-4418-1a5f-08df547f942d
X-MS-Exchange-CrossTenant-AuthSource: TY0PR02MB7150.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:31:43.7206 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: a77d40d9-dcba-4dda-b571-5f18e6da853f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pA3xXSanZTW5eUdRBTI4mDgUtCNbGOye1I747mISVLtj8GYrKwM9KfkZYxPD4H2kVQBiy37GXCbFtFncQZ8yJ0doFkHG7b1IArCuv8vfWoo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR02MB6749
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

Add a hardware monitoring driver for Advantech EIO embedded controllers.
It communicates with the embedded controller through PMC using the eio_core
framework. Sensor values are accessed through dedicated PMC commands.

Designed as a child driver of the eio_core MFD driver and is automatically
probed when the core driver is loaded.

Signed-off-by: Ramiro Oliveira <ramiro.oliveira@advantech.com>
---
 MAINTAINERS               |    1 +
 drivers/hwmon/Kconfig     |   11 +
 drivers/hwmon/Makefile    |    1 +
 drivers/hwmon/eio-hwmon.c | 1056 +++++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 1069 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 636bf2bff5b9..b9df45672b81 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -646,6 +646,7 @@ ADVANTECH EIO DRIVER
 M:	Ramiro Oliveira <ramiro.oliveira@advantech.com>
 S:	Maintained
 F:	drivers/gpio/gpio-eio.c
+F:	drivers/hwmon/eio-hwmon.c
 F:	drivers/mfd/eio_core.c
 F:	include/linux/mfd/eio.h
 
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 47ac786d4b11..36892e16d389 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -2206,6 +2206,17 @@ config SENSORS_EIC7700_PVT
 	  This driver can also be built as a module. If so, the module will be
 	  called eic7700-pvt.
 
+config SENSORS_EIO
+	tristate "Advantech EIO HWMON"
+	depends on MFD_EIO
+	depends on THERMAL || THERMAL=n
+	help
+	  If you say yes here you get support for the Advantech EIO
+	  temperature, voltage and fan speed monitoring block.
+
+	  This driver can also be built as a module. If so, the module
+	  will be called eio-hwmon
+
 config SENSORS_EMC1403
 	tristate "SMSC EMC1403/23 thermal sensor"
 	depends on I2C
diff --git a/drivers/hwmon/Makefile b/drivers/hwmon/Makefile
index d1f1d5d24227..5cfb2fd7617b 100644
--- a/drivers/hwmon/Makefile
+++ b/drivers/hwmon/Makefile
@@ -77,6 +77,7 @@ obj-$(CONFIG_SENSORS_DME1737)	+= dme1737.o
 obj-$(CONFIG_SENSORS_DRIVETEMP)	+= drivetemp.o
 obj-$(CONFIG_SENSORS_DS1621)	+= ds1621.o
 obj-$(CONFIG_SENSORS_EIC7700_PVT) += eic7700-pvt.o
+obj-$(CONFIG_SENSORS_EIO)	+= eio-hwmon.o
 obj-$(CONFIG_SENSORS_EMC1403)	+= emc1403.o
 obj-$(CONFIG_SENSORS_EMC1812)	+= emc1812.o
 obj-$(CONFIG_SENSORS_EMC2103)	+= emc2103.o
diff --git a/drivers/hwmon/eio-hwmon.c b/drivers/hwmon/eio-hwmon.c
new file mode 100644
index 000000000000..ca7518045a7e
--- /dev/null
+++ b/drivers/hwmon/eio-hwmon.c
@@ -0,0 +1,1056 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Hardware Monitoring driver for Advantech EIO embedded controller.
+ *
+ * Copyright (C) 2025 Advantech Corporation. All rights reserved.
+ */
+
+#include <linux/errno.h>
+#include <linux/hwmon.h>
+#include <linux/mfd/core.h>
+#include <linux/mfd/eio.h>
+#include <linux/module.h>
+#include <linux/thermal.h>
+
+#define MAX_CMD_SIZE 4
+#define MAX_NAME 32
+
+#define DECI_KELVIN_TO_MILLI_CELSIUS(t) (((t) - 2731) * 100)
+#define MILLI_CELSIUS_TO_DECI_KELVIN(t) (((t) / 100) + 2731)
+#define MIN_TEMP	1000
+#define MAX_TEMP	125000
+
+#define THERM_STS_AVAIL           BIT(0)
+#define THERM_STS_THROTTLE_AVAIL  BIT(1)
+#define THERM_STS_POWEROFF_AVAIL  BIT(2)
+#define THERM_STS_SHUTDOWN_AVAIL  BIT(3)
+#define CTRL_STATE                0x00
+#define CTRL_TYPE                 0x01
+#define CTRL_CTRL		0x02
+#define CTRL_ERROR		0x04
+#define CTRL_VALUE		0x10
+#define CTRL_INVERT		0x11
+#define CTRL_FREQ		0x12
+#define CTRL_THERM_HIGH		0x13
+#define CTRL_THERM_LOW		0x14
+#define CTRL_THERM_STOP		0x15
+#define CTRL_PWM_HIGH		0x16
+#define CTRL_PWM_LOW		0x17
+#define CTRL_THERM_SRC		0x20
+#define CTRL_SHUTDOWN_HI	  0x41
+#define CTRL_POWEROFF_HI	  0x31
+#define CTRL_THROTTLE_HI	  0x21
+
+#define CTRLMODE_STOP   0x00
+#define CTRLMODE_FULL   0x01
+#define CTRLMODE_MANUAL 0x02
+#define CTRLMODE_AUTO   0x03
+
+#define FAN_MODE_MASK   GENMASK(1, 0)
+#define FAN_SCM_BIT     BIT(2)
+#define FAN_FRAME_BIT   BIT(3)
+#define FAN_SRC_MASK    GENMASK(7, 4)
+#define FAN_SRC(val)    (((int)(val)) >> 4)
+
+#define THERMAL_POLLING_DELAY	  2000 /* millisecond */
+#define THERMAL_PASSIVE_DELAY	  1000
+
+#define TRIP_NUM		 3
+#define TRIP_SHUTDOWN		 0
+#define TRIP_POWEROFF		 1
+#define TRIP_THROTTLE		 2
+#define CTRL_STS_THROTTLE	 0x20
+#define CTRL_STS_POWEROFF	 0x30
+#define CTRL_STS_SHUTDOWN	 0x40
+
+#define EIO_ITEM_INPUT		1
+#define EIO_ITEM_MAX		2
+#define EIO_ITEM_MIN		3
+#define EIO_ITEM_CRIT		4
+#define EIO_ITEM_EMERGENCY	5
+
+#define EIO_MAX_IN   8
+#define EIO_MAX_CURR 2
+#define EIO_MAX_TEMP 4
+#define EIO_MAX_FAN  4
+#define EIO_MAX_INTRUSION  1
+
+enum _sen_type {
+	NONE,
+	VOLTAGE,
+	CURRENT,
+	TEMP,
+	FAN,
+	CASEOPEN,
+};
+
+struct eio_chan {
+	bool available;
+	u8   label_idx;
+};
+
+struct eio_hwmon_dev {
+	struct device *mfd;
+	struct device *hwmon;
+	struct eio_chan in[EIO_MAX_IN];
+	struct eio_chan curr[EIO_MAX_CURR];
+	struct eio_chan temp[EIO_MAX_TEMP];
+	struct eio_chan fan[EIO_MAX_FAN];
+	struct eio_chan intrusion;
+
+	struct thermal_zone_device *tzd[EIO_MAX_TEMP];
+
+	struct thermal_zone_device *fan_tzd[EIO_MAX_FAN];
+	struct thermal_cooling_device *fan_cdev[EIO_MAX_FAN];
+};
+
+
+static const u8 ctrl_sts_map[] = {
+	CTRL_STS_SHUTDOWN, CTRL_STS_POWEROFF, CTRL_STS_THROTTLE
+};
+
+static const struct {
+	u8 cmd;
+	u8 max;
+	signed int shift;
+	char name[MAX_NAME];
+	u8 ctrl[16];
+	u16 multi[16];
+	char item[16][MAX_NAME];
+	char labels[32][MAX_NAME];
+} sen_info[] = {
+	{ 0x00, 0, 0, "none" },
+	{ 0x12, 8, 0, "in",
+		{ 0xFF, 0x10, 0x11, 0x12 },
+		{ 1,    10,   10,   10 },
+		{ "label", "input", "max", "min" },
+		{ "5V", "5Vs5", "12V", "12Vs5",
+		  "3V3", "3V3", "5Vsb", "3Vsb",
+		  "Vcmos", "Vbat", "Vdc", "Vstb",
+		  "Vcore_a", "Vcore_b", "", "",
+		  "Voem0", "Voem1", "Voem2", "Voem3"
+		},
+	},
+	{ 0x1a, 2, 0, "curr",
+		{ 0xFF, 0x10, 0x11, 0x12 },
+		{ 1,    10,   10,   10 },
+		{ "label", "input", "max", "min" },
+		{ "dc", "oem0" },
+	},
+	{ 0x10, 4, -2731, "temp",
+		{ 0xFF, 0x10, 0x11, 0x12, 0x21, 0x41 },
+		{ 1,    100,  100,  100,  100,  100 },
+		{ "label", "input", "max", "min", "crit", "emergency" },
+		{ "cpu0", "cpu1", "cpu2", "cpu3",
+		  "sys0", "sys1", "sys2", "sys3",
+		  "aux0", "aux1", "aux2", "aux3",
+		  "dimm0", "dimm1", "dimm2", "dimm3",
+		  "pch", "gpu", "", "",
+		  "", "", "", "",
+		  "", "", "", "",
+		  "oem0", "oem1", "oem", "oem3" },
+	},
+	{ 0x24, 4, 0, "fan",
+		{ 0xFF, 0x1A },
+		{ 1, 1 },
+		{ "label", "input"},
+		{ "cpu0", "cpu1", "cpu2", "cpu3",
+		  "sys0", "sys1", "sys2", "sys3",
+		  "", "", "", "", "", "", "", "",
+		  "", "", "", "", "", "", "", "",
+		  "", "", "", "",
+		  "oem0", "oem1", "oem2", "oem3",
+		},
+	},
+	{ 0x28, 1, 0, "intrusion",
+		{ 0xFF, 0x02 },
+		{ 1, 1 },
+		{ "label", "input" },
+		{ "case_open" }
+	}
+};
+
+static const struct {
+	enum _sen_type type;
+	u8   ctrl;
+	int  size;
+	bool write;
+} eio_hwmon_ctrl_param[] = {
+	{ NONE,     0x00, 0, false },
+
+	{ VOLTAGE,  0x00, 1, false }, { VOLTAGE,  0x01, 1, false },
+	{ VOLTAGE,  0x10, 2, false }, { VOLTAGE,  0x11, 2, false },
+	{ VOLTAGE,  0x12, 2, false },
+
+	{ CURRENT,  0x00, 1, false }, { CURRENT,  0x01, 1, false },
+	{ CURRENT,  0x10, 2, false }, { CURRENT,  0x11, 2, false },
+	{ CURRENT,  0x12, 2, false },
+
+	{ TEMP,	    0x00, 2, false }, { TEMP,	  0x01, 1, false },
+	{ TEMP,     0x04, 1, false }, { TEMP,	  0x10, 2, false },
+	{ TEMP,     0x11, 2, false }, { TEMP,	  0x12, 2, false },
+	{ TEMP,     0x20, 2, false }, { TEMP,	  0x21, 2, false },
+	{ TEMP,     0x30, 2, false }, { TEMP,	  0x31, 2, false },
+	{ TEMP,     0x40, 2, false }, { TEMP,	  0x41, 2, false },
+
+	{ FAN,      0x00, 1, false }, { FAN,      0x01, 1, false },
+	{ FAN,      0x02, 1, true  }, { FAN,      0x03, 1, true  },
+	{ FAN,      0x10, 1, false }, { FAN,      0x11, 1, true  },
+	{ FAN,      0x12, 4, false }, { FAN,      0x13, 2, true  },
+	{ FAN,      0x14, 2, true  }, { FAN,      0x15, 2, true  },
+	{ FAN,      0x16, 1, true  }, { FAN,      0x17, 1, true  },
+	{ FAN,      0x1A, 2, false }, { FAN,      0x20, 1, false },
+
+	{ CASEOPEN, 0x00, 1, false }, { CASEOPEN, 0x02, 1, true  },
+};
+
+static int para_idx(enum _sen_type type, u8 ctrl)
+{
+	int i;
+
+	for (i = 1 ; i < ARRAY_SIZE(eio_hwmon_ctrl_param) ; i++)
+		if (type == eio_hwmon_ctrl_param[i].type &&
+		    ctrl == eio_hwmon_ctrl_param[i].ctrl)
+			return i;
+
+	return 0;
+}
+
+static int pmc_read(struct device *mfd, enum _sen_type type, u8 dev_id, u8 ctrl, void *data)
+{
+	int idx = para_idx(type, ctrl);
+	int ret = 0;
+
+	if (idx == 0)
+		return -EINVAL;
+
+	if (WARN_ON(!data))
+		return -EINVAL;
+
+	struct pmc_op op = {
+		 .cmd       = sen_info[type].cmd | EIO_FLAG_PMC_READ,
+		 .control   = ctrl,
+		 .device_id = dev_id,
+		 .size	    = eio_hwmon_ctrl_param[idx].size,
+		 .payload   = (u8 *)data,
+	};
+
+	ret = eio_core_pmc_operation(mfd, &op);
+	return ret;
+}
+
+static int pmc_write(struct device *mfd, enum _sen_type type, u8 dev_id, u8 ctrl, void *data)
+{
+	int idx = para_idx(type, ctrl);
+
+	if (idx == 0)
+		return -EINVAL;
+	struct pmc_op op = {
+		.cmd       = sen_info[type].cmd,
+		.control   = ctrl,
+		.device_id = dev_id,
+		.size      = eio_hwmon_ctrl_param[idx].size,
+		.payload   = (u8 *)data,
+	};
+	return eio_core_pmc_operation(mfd, &op);
+}
+
+/* Thermal zone operations */
+static int eio_tz_get_temp(struct thermal_zone_device *tzd, int *temp)
+{
+	struct eio_hwmon_dev *eio = thermal_zone_device_priv(tzd);
+	u16 val = 0;
+	int ret, i;
+
+	/* Find which channel this thermal zone belongs to */
+	for (i = 0; i < EIO_MAX_TEMP; i++) {
+		if (eio->tzd[i] == tzd)
+			break;
+	}
+
+	if (i >= EIO_MAX_TEMP)
+		return -ENODEV;
+
+	ret = pmc_read(eio->mfd, TEMP, i, sen_info[TEMP].ctrl[EIO_ITEM_INPUT], &val);
+	if (ret)
+		return ret;
+
+	*temp = DECI_KELVIN_TO_MILLI_CELSIUS(val);
+	return 0;
+}
+
+static int eio_tz_set_trip_temp(struct thermal_zone_device *tzd,
+		const struct thermal_trip *trip, int temp)
+{
+	struct eio_hwmon_dev *eio = thermal_zone_device_priv(tzd);
+	u16 val = MILLI_CELSIUS_TO_DECI_KELVIN(temp);
+	u8 ctrl;
+	int i;
+
+	for (i = 0; i < EIO_MAX_TEMP; i++) {
+		if (eio->tzd[i] == tzd)
+			break;
+	}
+	if (i >= EIO_MAX_TEMP)
+		return -ENODEV;
+
+	if ((temp < MIN_TEMP) || (temp > MAX_TEMP))
+		return -EINVAL;
+
+	switch (trip->type) {
+	case THERMAL_TRIP_CRITICAL:
+		ctrl = CTRL_SHUTDOWN_HI;
+		break;
+	case THERMAL_TRIP_HOT:
+		ctrl = CTRL_POWEROFF_HI;
+		break;
+	case THERMAL_TRIP_PASSIVE:
+		ctrl = CTRL_THROTTLE_HI;
+		break;
+	default:
+		return -EINVAL;
+	}
+	return pmc_write(eio->mfd, TEMP, i, ctrl, &val);
+}
+
+static int eio_tz_change_mode(struct thermal_zone_device *tzd,
+			      enum thermal_device_mode mode)
+{
+	struct eio_hwmon_dev *eio = thermal_zone_device_priv(tzd);
+	int trip, ret, i;
+
+	for (i = 0; i < EIO_MAX_TEMP; i++) {
+		if (eio->tzd[i] == tzd)
+			break;
+	}
+	if (i >= EIO_MAX_TEMP)
+		return -ENODEV;
+
+	for (trip = 0; trip < TRIP_NUM; trip++) {
+		ret = pmc_write(eio->mfd, TEMP, i, ctrl_sts_map[trip], &mode);
+		if (ret)
+			return ret;
+	}
+
+	return ret;
+}
+
+static const struct thermal_zone_params eio_thermal_params = {
+	.no_hwmon = true,
+};
+
+static const struct thermal_zone_device_ops eio_thermal_ops = {
+	.get_temp = eio_tz_get_temp,
+	.set_trip_temp = eio_tz_set_trip_temp,
+	.change_mode   = eio_tz_change_mode,
+};
+
+static int eio_fan_tz_get_temp(struct thermal_zone_device *tzd, int *temp)
+{
+	struct eio_hwmon_dev *eio = thermal_zone_device_priv(tzd);
+	int i;
+	u8 sensor = 0;
+	u16 val = 0;
+	int ret;
+
+	for (i = 0; i < EIO_MAX_FAN; i++) {
+		if (eio->fan_tzd[i] == tzd)
+			break;
+	}
+	if (i >= EIO_MAX_FAN)
+		return -ENODEV;
+
+	ret = pmc_read(eio->mfd, FAN, i, CTRL_CTRL, &sensor);
+	if (ret)
+		return ret;
+
+	ret = pmc_read(eio->mfd, TEMP, FAN_SRC(sensor), sen_info[TEMP].ctrl[EIO_ITEM_INPUT], &val);
+	if (ret)
+		return ret;
+
+	*temp = DECI_KELVIN_TO_MILLI_CELSIUS(val);
+	return 0;
+}
+
+static int eio_fan_tz_set_trip_temp(struct thermal_zone_device *tzd, const struct thermal_trip *trip, int temp)
+{
+	struct eio_hwmon_dev *eio = thermal_zone_device_priv(tzd);
+	u16 val = MILLI_CELSIUS_TO_DECI_KELVIN(temp);
+	u8 ctrl;
+	int i;
+
+	for (i = 0; i < EIO_MAX_FAN; i++) {
+		if (eio->fan_tzd[i] == tzd)
+			break;
+	}
+	if (i >= EIO_MAX_FAN)
+		return -ENODEV;
+
+	if ((temp < MIN_TEMP) || (temp > MAX_TEMP))
+		return -EINVAL;
+
+	switch (trip->type) {
+	case THERMAL_TRIP_HOT:
+		ctrl = CTRL_THERM_HIGH;
+		break;
+	case THERMAL_TRIP_ACTIVE:
+		ctrl = CTRL_THERM_LOW;
+		break;
+	case THERMAL_TRIP_PASSIVE:
+		ctrl = CTRL_THERM_STOP;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return pmc_write(eio->mfd, FAN, i, ctrl, &val);
+}
+
+static bool eio_fan_should_bind(struct thermal_zone_device *tzd,
+				const struct thermal_trip *trip,
+				struct thermal_cooling_device *cdev,
+				struct cooling_spec *spec)
+{
+	struct eio_hwmon_dev *eio = thermal_zone_device_priv(tzd);
+
+	if (!eio)
+		return false;
+
+	for (int i = 0; i < EIO_MAX_FAN; i++) {
+		if (eio->fan_cdev[i] == cdev)
+			return true;
+	}
+
+	return false;
+}
+
+static const struct thermal_zone_device_ops eio_fan_tz_ops = {
+	.get_temp = eio_fan_tz_get_temp,
+	.set_trip_temp = eio_fan_tz_set_trip_temp,
+	.should_bind   = eio_fan_should_bind,
+};
+
+static int eio_fan_cdev_get_max_state(struct thermal_cooling_device *cdev, unsigned long *state)
+{
+	*state = 100;
+	return 0;
+}
+
+static int eio_fan_cdev_get_cur_state(struct thermal_cooling_device *cdev, unsigned long *state)
+{
+	struct eio_hwmon_dev *eio = cdev->devdata;
+	int i;
+	u8 fan_mode = 0;
+	u8 duty = 0;
+	int ret;
+
+	for (i = 0; i < EIO_MAX_FAN; i++) {
+		if (eio->fan_cdev[i] == cdev)
+			break;
+	}
+	if (i >= EIO_MAX_FAN)
+		return -ENODEV;
+
+	ret = pmc_read(eio->mfd, FAN, i, CTRL_CTRL, &fan_mode);
+	if (ret)
+		return ret;
+
+	switch (fan_mode & FAN_MODE_MASK) {
+	case CTRLMODE_STOP:
+		*state = 0;
+		break;
+	case CTRLMODE_FULL:
+		*state = 100;
+		break;
+	case CTRLMODE_AUTO:
+		*state = 0;
+		break;
+	case CTRLMODE_MANUAL:
+		ret = pmc_read(eio->mfd, FAN, i, CTRL_VALUE, &duty);
+		if (ret)
+			return ret;
+		*state = clamp_val(duty, 0, 100);
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int eio_fan_cdev_set_cur_state(struct thermal_cooling_device *cdev, unsigned long state)
+{
+	struct eio_hwmon_dev *eio = cdev->devdata;
+	int i;
+	u8 ctrl = 0;
+	u8 duty;
+	int ret;
+
+	for (i = 0; i < EIO_MAX_FAN; i++) {
+		if (eio->fan_cdev[i] == cdev)
+			break;
+	}
+	if (i >= EIO_MAX_FAN)
+		return -ENODEV;
+
+	ret = pmc_read(eio->mfd, FAN, i, CTRL_CTRL, &ctrl);
+	if (ret)
+		return ret;
+
+	if ((ctrl & FAN_MODE_MASK) != CTRLMODE_MANUAL)
+		return -EOPNOTSUPP;
+
+	duty = clamp_val((u8)state, 0, 100);
+	return pmc_write(eio->mfd, FAN, i, CTRL_VALUE, &duty);
+}
+
+static const struct thermal_cooling_device_ops eio_fan_cdev_ops = {
+	.get_max_state = eio_fan_cdev_get_max_state,
+	.get_cur_state = eio_fan_cdev_get_cur_state,
+	.set_cur_state = eio_fan_cdev_set_cur_state,
+};
+
+static ssize_t fan_mode_show(struct device *dev, struct device_attribute *attr,
+			     char *buf)
+{
+	static const char * const names[] = { "Stop", "Full", "Manual", "Auto" };
+	struct thermal_cooling_device *cdev = dev_get_drvdata(dev);
+	struct eio_hwmon_dev *eio = cdev->devdata;
+	u8 mode = 0;
+	int ret, i;
+
+	for (i = 0; i < EIO_MAX_FAN; i++) {
+		if (eio->fan_cdev[i] == cdev)
+			break;
+	}
+	if (i >= EIO_MAX_FAN)
+		return -ENODEV;
+
+	ret = pmc_read(eio->mfd, FAN, i, CTRL_CTRL, &mode);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "%s\n", names[mode & FAN_MODE_MASK]);
+}
+
+static ssize_t fan_mode_store(struct device *dev, struct device_attribute *attr,
+			      const char *buf, size_t count)
+{
+	static const char * const names[] = { "Stop", "Full", "Manual", "Auto" };
+	struct thermal_cooling_device *cdev = dev_get_drvdata(dev);
+	struct eio_hwmon_dev *eio = cdev->devdata;
+	u8 ctrl, newc;
+	int mode_idx, ret, i;
+
+	for (i = 0; i < EIO_MAX_FAN; i++) {
+		if (eio->fan_cdev[i] == cdev)
+			break;
+	}
+	if (i >= EIO_MAX_FAN)
+		return -ENODEV;
+
+	for (mode_idx = 0; mode_idx < ARRAY_SIZE(names); mode_idx++) {
+		if (strncasecmp(buf, names[mode_idx], strlen(names[mode_idx])))
+			continue;
+
+		ret = pmc_read(eio->mfd, FAN, i, CTRL_CTRL, &ctrl);
+		if (ret)
+			return -EIO;
+
+		newc  = ctrl & FAN_SRC_MASK;
+
+		switch (mode_idx) {
+		case CTRLMODE_AUTO:
+			newc |= FAN_FRAME_BIT;
+			newc &= ~FAN_SCM_BIT;
+			newc |= CTRLMODE_AUTO;
+			break;
+		case CTRLMODE_MANUAL:
+			newc &= ~FAN_FRAME_BIT;
+			newc &= ~FAN_SCM_BIT;
+			newc |= CTRLMODE_MANUAL;
+			break;
+		case CTRLMODE_FULL:
+			newc &= ~FAN_FRAME_BIT;
+			newc &= ~FAN_SCM_BIT;
+			newc |= CTRLMODE_FULL;
+			break;
+		case CTRLMODE_STOP:
+		default:
+			newc &= ~FAN_FRAME_BIT;
+			newc &= ~FAN_SCM_BIT;
+			newc |= CTRLMODE_STOP;
+			break;
+		}
+
+		ret = pmc_write(eio->mfd, FAN, i, CTRL_CTRL, &newc);
+		return ret ? ret : count;
+	}
+
+	return -EINVAL;
+}
+
+static DEVICE_ATTR_RW(fan_mode);
+
+static umode_t eio_is_visible(const void *drvdata, enum hwmon_sensor_types type,
+			      u32 attr, int channel)
+{
+	const struct eio_hwmon_dev *eio = drvdata;
+
+	switch (type) {
+	case hwmon_in:
+		return (channel < EIO_MAX_IN && eio->in[channel].available) ? 0444 : 0;
+	case hwmon_curr:
+		return (channel < EIO_MAX_CURR && eio->curr[channel].available) ? 0444 : 0;
+	case hwmon_temp:
+		return (channel < EIO_MAX_TEMP && eio->temp[channel].available) ? 0444 : 0;
+	case hwmon_fan:
+		return (channel < EIO_MAX_FAN && eio->fan[channel].available) ? 0444 : 0;
+	case hwmon_intrusion:
+		return (channel < EIO_MAX_INTRUSION && eio->intrusion.available) ? 0444 : 0;
+	default:
+		return 0;
+	}
+}
+
+static int eio_read(struct device *dev, enum hwmon_sensor_types type,
+		    u32 attr, int channel, long *val)
+{
+	struct eio_hwmon_dev *eio = dev_get_drvdata(dev);
+	u8 data[MAX_CMD_SIZE] = {};
+	enum _sen_type ec_type;
+	u8 item;
+	u32 raw;
+	int ret;
+
+	switch (type) {
+	case hwmon_in:
+		switch (attr) {
+		case hwmon_in_input:
+			item = EIO_ITEM_INPUT;
+			break;
+		case hwmon_in_max:
+			item = EIO_ITEM_MAX;
+			break;
+		case hwmon_in_min:
+			item = EIO_ITEM_MIN;
+			break;
+		default:
+			return -EOPNOTSUPP;
+		}
+		ec_type = VOLTAGE;
+		break;
+	case hwmon_curr:
+		switch (attr) {
+		case hwmon_curr_input:
+			item = EIO_ITEM_INPUT;
+			break;
+		case hwmon_curr_max:
+			item = EIO_ITEM_MAX;
+			break;
+		case hwmon_curr_min:
+			item = EIO_ITEM_MIN;
+			break;
+		default:
+			return -EOPNOTSUPP;
+		}
+		ec_type = CURRENT;
+		break;
+	case hwmon_temp:
+		switch (attr) {
+		case hwmon_temp_input:
+			item = EIO_ITEM_INPUT;
+			break;
+		case hwmon_temp_max:
+			item = EIO_ITEM_MAX;
+			break;
+		case hwmon_temp_min:
+			item = EIO_ITEM_MIN;
+			break;
+		case hwmon_temp_crit:
+			item = EIO_ITEM_CRIT;
+			break;
+		case hwmon_temp_emergency:
+			item = EIO_ITEM_EMERGENCY;
+			break;
+		default:
+			return -EOPNOTSUPP;
+		}
+		ec_type = TEMP;
+		break;
+	case hwmon_fan:
+		if (attr != hwmon_fan_input)
+			return -EOPNOTSUPP;
+		item = EIO_ITEM_INPUT;
+		ec_type = FAN;
+		break;
+	case hwmon_intrusion:
+		if (attr != hwmon_intrusion_alarm)
+			return -EOPNOTSUPP;
+		item = EIO_ITEM_INPUT;
+		ec_type = CASEOPEN;
+		channel = 0;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	ret = pmc_read(eio->mfd, ec_type, channel, sen_info[ec_type].ctrl[item], data);
+	if (ret)
+		return ret;
+
+	raw = (u32)data[0] | (u32)data[1] << 8 | (u32)data[2] << 16 | (u32)data[3] << 24;
+	*val = ((long)(signed int)raw + sen_info[ec_type].shift) *
+	       (long)sen_info[ec_type].multi[item];
+	return 0;
+}
+
+static int eio_read_string(struct device *dev, enum hwmon_sensor_types type,
+			   u32 attr, int channel, const char **str)
+{
+	struct eio_hwmon_dev *eio = dev_get_drvdata(dev);
+	enum _sen_type ec_type;
+	u8 label_idx;
+
+	switch (type) {
+	case hwmon_in:
+		if (attr != hwmon_in_label)
+			return -EOPNOTSUPP;
+		ec_type = VOLTAGE;
+		label_idx = eio->in[channel].label_idx;
+		break;
+	case hwmon_curr:
+		if (attr != hwmon_curr_label)
+			return -EOPNOTSUPP;
+		ec_type = CURRENT;
+		label_idx = eio->curr[channel].label_idx;
+		break;
+	case hwmon_temp:
+		if (attr != hwmon_temp_label)
+			return -EOPNOTSUPP;
+		ec_type = TEMP;
+		label_idx = eio->temp[channel].label_idx;
+		break;
+	case hwmon_fan:
+		if (attr != hwmon_fan_label)
+			return -EOPNOTSUPP;
+		ec_type = FAN;
+		label_idx = eio->fan[channel].label_idx;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	if (label_idx >= ARRAY_SIZE(sen_info[ec_type].labels))
+		return -EOPNOTSUPP;
+
+	*str = sen_info[ec_type].labels[label_idx];
+	return 0;
+}
+
+static const struct hwmon_ops eio_hwmon_ops = {
+	.is_visible  = eio_is_visible,
+	.read        = eio_read,
+	.read_string = eio_read_string,
+};
+
+static const struct hwmon_channel_info * const eio_hwmon_info[] = {
+	HWMON_CHANNEL_INFO(in,
+			   HWMON_I_LABEL | HWMON_I_INPUT | HWMON_I_MAX | HWMON_I_MIN,
+			   HWMON_I_LABEL | HWMON_I_INPUT | HWMON_I_MAX | HWMON_I_MIN,
+			   HWMON_I_LABEL | HWMON_I_INPUT | HWMON_I_MAX | HWMON_I_MIN,
+			   HWMON_I_LABEL | HWMON_I_INPUT | HWMON_I_MAX | HWMON_I_MIN,
+			   HWMON_I_LABEL | HWMON_I_INPUT | HWMON_I_MAX | HWMON_I_MIN,
+			   HWMON_I_LABEL | HWMON_I_INPUT | HWMON_I_MAX | HWMON_I_MIN,
+			   HWMON_I_LABEL | HWMON_I_INPUT | HWMON_I_MAX | HWMON_I_MIN,
+			   HWMON_I_LABEL | HWMON_I_INPUT | HWMON_I_MAX | HWMON_I_MIN),
+	HWMON_CHANNEL_INFO(curr,
+			   HWMON_C_LABEL | HWMON_C_INPUT | HWMON_C_MAX | HWMON_C_MIN,
+			   HWMON_C_LABEL | HWMON_C_INPUT | HWMON_C_MAX | HWMON_C_MIN),
+	HWMON_CHANNEL_INFO(temp,
+			   HWMON_T_LABEL | HWMON_T_INPUT | HWMON_T_MAX | HWMON_T_MIN | HWMON_T_CRIT | HWMON_T_EMERGENCY,
+			   HWMON_T_LABEL | HWMON_T_INPUT | HWMON_T_MAX | HWMON_T_MIN | HWMON_T_CRIT | HWMON_T_EMERGENCY,
+			   HWMON_T_LABEL | HWMON_T_INPUT | HWMON_T_MAX | HWMON_T_MIN | HWMON_T_CRIT | HWMON_T_EMERGENCY,
+			   HWMON_T_LABEL | HWMON_T_INPUT | HWMON_T_MAX | HWMON_T_MIN | HWMON_T_CRIT | HWMON_T_EMERGENCY),
+	HWMON_CHANNEL_INFO(fan,
+			   HWMON_F_LABEL | HWMON_F_INPUT,
+			   HWMON_F_LABEL | HWMON_F_INPUT,
+			   HWMON_F_LABEL | HWMON_F_INPUT,
+			   HWMON_F_LABEL | HWMON_F_INPUT),
+	HWMON_CHANNEL_INFO(intrusion, HWMON_INTRUSION_ALARM),
+	NULL,
+};
+
+static const struct hwmon_chip_info eio_chip_info = {
+	.ops  = &eio_hwmon_ops,
+	.info = eio_hwmon_info,
+};
+
+
+static int thermal_zone_init(struct device *mfd, struct eio_hwmon_dev *eio, u8 ch)
+{
+	u16 state = 0, name_idx = 0;
+	u16 hi_shutdown = 0, hi_poweroff = 0, hi_throttle = 0;
+	struct thermal_trip trips[3];
+	int ntrips = 0, throttle_temp, ret;
+
+	if (pmc_read(mfd, TEMP, ch, CTRL_STATE, &state) ||
+	    pmc_read(mfd, TEMP, ch, CTRL_TYPE, &name_idx)) {
+		return -EIO;
+	}
+
+	if (!(state & THERM_STS_AVAIL) ||
+	    !((state & THERM_STS_THROTTLE_AVAIL) ||
+	      (state & THERM_STS_POWEROFF_AVAIL) ||
+	      (state & THERM_STS_SHUTDOWN_AVAIL))) {
+		return -ENODEV;
+	}
+
+	if (name_idx >= ARRAY_SIZE(sen_info[TEMP].labels) || !sen_info[TEMP].labels[name_idx][0])
+		return -EINVAL;
+
+	throttle_temp = MILLI_CELSIUS_TO_DECI_KELVIN(60000);
+	pmc_write(mfd, TEMP, ch, CTRL_THROTTLE_HI, &throttle_temp);
+
+	pmc_read(mfd, TEMP, ch, CTRL_SHUTDOWN_HI, &hi_shutdown);
+	pmc_read(mfd, TEMP, ch, CTRL_POWEROFF_HI, &hi_poweroff);
+	pmc_read(mfd, TEMP, ch, CTRL_THROTTLE_HI, &hi_throttle);
+
+	if (hi_shutdown) {
+		trips[ntrips++] = (struct thermal_trip){
+			.type = THERMAL_TRIP_CRITICAL,
+			.temperature = DECI_KELVIN_TO_MILLI_CELSIUS(hi_shutdown),
+			.flags = THERMAL_TRIP_FLAG_RW_TEMP,
+			.priv = THERMAL_INT_TO_TRIP_PRIV(TRIP_SHUTDOWN),
+		};
+	}
+	if (hi_poweroff) {
+		trips[ntrips++] = (struct thermal_trip){
+			.type = THERMAL_TRIP_HOT,
+			.temperature = DECI_KELVIN_TO_MILLI_CELSIUS(hi_poweroff),
+			.flags = THERMAL_TRIP_FLAG_RW_TEMP,
+			.priv = THERMAL_INT_TO_TRIP_PRIV(TRIP_POWEROFF),
+		};
+	}
+	if (hi_throttle) {
+		trips[ntrips++] = (struct thermal_trip){
+			.type = THERMAL_TRIP_PASSIVE,
+			.temperature = DECI_KELVIN_TO_MILLI_CELSIUS(hi_throttle),
+			.flags = THERMAL_TRIP_FLAG_RW_TEMP,
+			.priv = THERMAL_INT_TO_TRIP_PRIV(TRIP_THROTTLE),
+		};
+	}
+	if (!ntrips)
+		return -ENODEV;
+
+	 eio->tzd[ch] = thermal_zone_device_register_with_trips(
+		sen_info[TEMP].labels[name_idx],
+		trips, ntrips, eio, &eio_thermal_ops, &eio_thermal_params,
+		THERMAL_PASSIVE_DELAY, THERMAL_POLLING_DELAY);
+
+	if (IS_ERR(eio->tzd[ch]))
+		return PTR_ERR(eio->tzd[ch]);
+
+	ret = thermal_zone_device_disable(eio->tzd[ch]);
+	if (ret)
+		goto err_zone;
+
+	return 0;
+
+err_zone:
+	thermal_zone_device_unregister(eio->tzd[ch]);
+	return ret;
+}
+
+static int fan_thermal_init(struct device *mfd, struct eio_hwmon_dev *eio, u8 fan_id)
+{
+	u8 state, name_idx, pwm_hi, pwm_lo;
+	u16 trip_hi, trip_lo, trip_stop;
+	struct thermal_trip trips[3];
+	int ntrips = 0;
+	int ret;
+
+	if (pmc_read(mfd, FAN, fan_id, CTRL_STATE, &state) ||
+		pmc_read(mfd, FAN, fan_id, CTRL_TYPE, &name_idx) ||
+		pmc_read(mfd, FAN, fan_id, CTRL_THERM_HIGH, &trip_hi) ||
+		pmc_read(mfd, FAN, fan_id, CTRL_THERM_LOW, &trip_lo) ||
+		pmc_read(mfd, FAN, fan_id, CTRL_THERM_STOP, &trip_stop) ||
+		pmc_read(mfd, FAN, fan_id, CTRL_PWM_HIGH, &pwm_hi) ||
+		pmc_read(mfd, FAN, fan_id, CTRL_PWM_LOW, &pwm_lo))
+		return -EIO;
+
+	if (!(state & 0x01))
+		return -ENODEV;
+
+	if (name_idx >= ARRAY_SIZE(sen_info[FAN].labels) ||
+		!sen_info[FAN].labels[name_idx][0])
+		return -EINVAL;
+
+	if (trip_hi) {
+		trips[ntrips++] = (struct thermal_trip) {
+			.type = THERMAL_TRIP_HOT,
+			.temperature = DECI_KELVIN_TO_MILLI_CELSIUS(trip_hi),
+			.flags = THERMAL_TRIP_FLAG_RW_TEMP,
+		};
+	}
+	if (trip_lo) {
+		trips[ntrips++] = (struct thermal_trip) {
+			.type = THERMAL_TRIP_ACTIVE,
+			.temperature = DECI_KELVIN_TO_MILLI_CELSIUS(trip_lo),
+			.flags = THERMAL_TRIP_FLAG_RW_TEMP,
+		};
+	}
+	if (trip_stop) {
+		trips[ntrips++] = (struct thermal_trip) {
+			.type = THERMAL_TRIP_PASSIVE,
+			.temperature = DECI_KELVIN_TO_MILLI_CELSIUS(trip_stop),
+			.flags = THERMAL_TRIP_FLAG_RW_TEMP,
+		};
+	}
+
+	if (!ntrips)
+		return -ENODEV;
+
+	eio->fan_cdev[fan_id] = devm_thermal_cooling_device_register(eio->hwmon,
+			sen_info[FAN].labels[name_idx], eio, &eio_fan_cdev_ops);
+	if (IS_ERR(eio->fan_cdev[fan_id]))
+		return PTR_ERR(eio->fan_cdev[fan_id]);
+
+	dev_set_drvdata(&eio->fan_cdev[fan_id]->device, eio->fan_cdev[fan_id]);
+	ret = device_create_file(&eio->fan_cdev[fan_id]->device, &dev_attr_fan_mode);
+	if (ret)
+		goto cdev_err;
+
+	eio->fan_tzd[fan_id] = thermal_zone_device_register_with_trips(
+			sen_info[FAN].labels[name_idx],
+			trips, ntrips, eio, &eio_fan_tz_ops, &eio_thermal_params,
+			THERMAL_PASSIVE_DELAY, THERMAL_POLLING_DELAY);
+	if (IS_ERR(eio->fan_tzd[fan_id])) {
+		ret = PTR_ERR(eio->fan_tzd[fan_id]);
+		goto cdev_err;
+	}
+
+	ret = thermal_zone_device_enable(eio->fan_tzd[fan_id]);
+	if (ret)
+		goto thermal_err;
+
+	return 0;
+
+thermal_err:
+	thermal_zone_device_unregister(eio->fan_tzd[fan_id]);
+cdev_err:
+	thermal_cooling_device_unregister(eio->fan_cdev[fan_id]);
+	return ret;
+}
+
+
+static int hwmon_init(struct device *mfd, struct eio_hwmon_dev *eio)
+{
+	enum _sen_type type;
+	u8 i, data[MAX_CMD_SIZE];
+	int n = 0;
+	int ret;
+
+	for (type = VOLTAGE ; type <= TEMP ; type++) {
+		struct eio_chan *chans = (type == VOLTAGE) ? eio->in :
+					(type == CURRENT) ? eio->curr : eio->temp;
+
+		for (i = 0 ; i < sen_info[type].max ; i++) {
+			memset(data, 0, sizeof(data));
+			if (pmc_read(mfd, type, i, 0x00, data) ||
+			    (data[0] & 0x01) == 0)
+				continue;
+
+			memset(data, 0, sizeof(data));
+			ret = pmc_read(mfd, type, i, 0x01, data);
+			if (ret != 0 && ret != -EINVAL)
+				continue;
+
+			chans[i].available = true;
+			chans[i].label_idx = data[0];
+			n++;
+		}
+	}
+
+	for (i = 0 ; i < sen_info[FAN].max ; i++) {
+		memset(data, 0, sizeof(data));
+		if (pmc_read(mfd, FAN, i, 0x00, data) ||
+		    (data[0] & 0x01) == 0)
+			continue;
+
+		memset(data, 0, sizeof(data));
+		ret = pmc_read(mfd, FAN, i, 0x01, data);
+		if (ret != 0 && ret != -EINVAL)
+			continue;
+
+		eio->fan[i].available = true;
+		eio->fan[i].label_idx = data[0];
+		n++;
+	}
+
+	memset(data, 0, sizeof(data));
+	if (!pmc_read(mfd, CASEOPEN, 0, 0x00, data) && (data[0] & 0x01)) {
+		eio->intrusion.available = true;
+		n++;
+	}
+
+	return n;
+}
+
+static int hwmon_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct eio_hwmon_dev *eio;
+	struct eio_dev *eio_dev = dev_get_drvdata(dev->parent);
+	int ret;
+
+	if (!eio_dev) {
+		dev_err(dev, "Error contact eio_core\n");
+		return -ENODEV;
+	}
+
+	eio = devm_kzalloc(dev, sizeof(*eio), GFP_KERNEL);
+	if (!eio)
+		return -ENOMEM;
+
+	eio->mfd = dev->parent;
+
+	if (hwmon_init(dev->parent, eio) <= 0)
+		return -ENODEV;
+
+	eio->hwmon = devm_hwmon_device_register_with_info(dev, KBUILD_MODNAME,
+						     eio, &eio_chip_info, NULL);
+	if (IS_ERR(eio->hwmon))
+		return PTR_ERR_OR_ZERO(eio->hwmon);
+
+	for (int i = 0 ; i < sen_info[TEMP].max ; i++) {
+		if (eio->temp[i].available) {
+			ret = thermal_zone_init(eio->mfd, eio, i);
+			if (ret)
+				dev_warn(eio->hwmon, "Failed to init thermal zone for channel %d: %d\n", i, ret);
+		}
+	}
+	for (int i = 0; i < sen_info[FAN].max; i++) {
+		if (eio->fan[i].available) {
+			ret = fan_thermal_init(eio->mfd, eio, i);
+			if (ret)
+				dev_warn(eio->hwmon, "Failed to init fan thermal %d: %d\n", i, ret);
+	}
+}
+	return 0;
+
+}
+
+static struct platform_driver eio_hwmon_driver = {
+	.probe  = hwmon_probe,
+	.driver = {
+		.name = "eio_hwmon",
+	},
+};
+
+module_platform_driver(eio_hwmon_driver);
+
+MODULE_AUTHOR("Wenkai Chung <wenkai.chung@advantech.com.tw>");
+MODULE_AUTHOR("Ramiro Oliveira <ramiro.oliveira@advantech.com>");
+MODULE_DESCRIPTION("Hardware monitor driver for Advantech EIO embedded controller");
+MODULE_LICENSE("GPL");

-- 
2.43.0

