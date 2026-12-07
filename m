Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F09606A322
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=advantech.com header.i=@advantech.com header.a=rsa-sha256 header.s=selector2 header.b=x2nso55X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC9D010E1E0;
	Mon,  7 Dec 2026 16:32:15 +0000 (UTC)
Received: from TYPPR03CU001.outbound.protection.outlook.com
 (mail-japaneastazon11022127.outbound.protection.outlook.com [52.101.126.127])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8049210F48F
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:32:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZC1EXjEmRysXCdJOGx+elNt2jPXo2F1NUqDBatjFR8bWJZV2X3qcIvmLSxLg65U6dALXxlY1PXhEL2aOCAeCkImY34+Up4VAFyGY3mgwHk+NgvQZDkLhHFNr1AHdE9Fl48gAicZghm6zkYsa04llw2xav8Mcr9y6/c4q1m2Gu+BndWxJRCibT1ChreHS342o4WwTkike5utlFp0+/YOtWtVgmWD0RWtTxBIgTYQPW165ntBy81WKDfSwty6ooCeDNwR2YlFbQrSrF5Nszx29CHn1mx1VSrBumy/mCz4EdLGELa/1k440XuVCQ4vjkfuOzf2GciLDkldgJfzzQpLIWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qh0iMQVQHfADSMp29g9W9gVknFJpoKhZDACBbiBkk3o=;
 b=j731vn1xML2FcpeKMtkz8Je28lrbZ/PnWnxpCMaS8b2llQXv+jouXJxyQYyu0g8t8svjBUclA6saU1juGQmryr+At+mDqcd9kEGRqnqpH68O5bO8iiysKXdEJytZSJSoGcZvnTnHBSYVYIja4BMzXvs8YvjyRtoHYqWPkXqKo2ruSnjBdF/I5MSJyVti6W5fdbusXKMDuP1wOo4Mx0TJms8VKwKxH6dhFOTPnMi3MXP0hoK9uWuecZRpaqejAdqanuokHs0qnjlP2ZQZE1IgggwW5RpRSLzCtzolvNR4mIDop4G+Uyi9rvzZDLeFAQ2ZsXaTdSxF945I++b4w3+q5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=advantech.de; dmarc=pass action=none header.from=advantech.com; 
 dkim=pass header.d=advantech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=advantech.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qh0iMQVQHfADSMp29g9W9gVknFJpoKhZDACBbiBkk3o=;
 b=x2nso55X5KrDaPK9boGoAdT7DoRG7jvBtJqiCMWjboSechw38yzl3B5hZ8CMWZLAWzHSUhdD4GgmQoROBhzpDIxQHHyUy8VvsnDCMS4L9cCyFCDRrg4vDKhq754seKMEN4qmGpDCKZBoZHZNUow8eo3JKLkEJ/ZZVkMMOy7JVaa/Nr0oVfkO8xRuobQtvqQpX7B0uoUkbX/CrF92cOKWuU9M/2QEsHs9z8iZ38P0VcunCpwYKn6u6MSXp3u1QUBZAAiBTt7/3ngDIsOcsQfFxtz8EALGn1eCIe8Ojy+bd3eUPRzovdxFH2NaOjTwZ64YKIt3oyk5G36HxBmONRvQZA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=advantech.com;
Received: from TY0PR02MB7150.apcprd02.prod.outlook.com (2603:1096:405:8::9) by
 JH0PR02MB7480.apcprd02.prod.outlook.com with HTTP via P2P;
 Mon, 7 Dec 2026 16:32:04 +0000
Received: from TY0PR02MB7150.apcprd02.prod.outlook.com
 ([fe80::b4a4:8ef5:d8f0:169b]) by TY0PR02MB7150.apcprd02.prod.outlook.com
 ([fe80::b4a4:8ef5:d8f0:169b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:32:04 +0000
From: Ramiro Oliveira <ramiro.oliveira@advantech.com>
Date: Mon, 07 Dec 2026 17:31:07 +0100
Subject: [PATCH v3 6/6] watchdog: add Advantech EIO Watchdog driver
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-upstream-v3-v3-6-edf087ac8ae3@advantech.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=18392;
 i=ramiro.oliveira@advantech.com; h=from:subject:message-id;
 bh=Ejyj7Xs5vRXMZGXYBcMgIC6v3ARWiZaNwjtH+QUX2iY=;
 b=owEB7QES/pANAwAKAc7t0Ke8vbAJAcsmYgBrFt9VbTcTBQ6m5WrMyKzT4k+RA6tJwkoxY2jl1
 LkVVhcW7BKJAbMEAAEKAB0WIQS1Nkng0ZvJmBKh6GLO7dCnvL2wCQUCaxbfVQAKCRDO7dCnvL2w
 CenrDACddgZeuytBdMRBNk7/KyH5XRkyPRhxpVGtCwiN2CPan3ssVvUbkg3trvwqe6WPkT3/Gt1
 uuWo2aq1ionYMdzaFo8hEiNS2IbXgDO7eBqLdi13SZmQttPpKUGWdywrb3PUTLqBQmFCrnAU6us
 LkPGqQSoKP85oDVDD2cSK/6iiZ0RozjQ/wqKGojDskLYGBUyuFF6TIk1B6hhcQoNIl1HI9BRxgv
 XlKJ5VE8FwH1dkCdn0DAniPo1fx6cpa2ym8GVWLYlF5/o3ohJgo4Bih4qtvZoAQMChrz//k9SGA
 oU844Dj/xDfJ2MVTB6Cre7MAbY7lK4EINhhZluG0bCVTczv/nWCdqetmjjYWOr/Kivjfhyj7hNX
 iM0c8v0TXMsMb75YXqUCveUKd/ImOhDvmSTLvssdJu6fXhh8ZEsG4UW5CYjnkWc0C6tI/fQ90U1
 8kTdVb5tk835Sk/ppwR+PHQMqdGq/VC0uWY+4Fphdvny+obGSTinLbz4qP3JGwR0A9W08=
X-Developer-Key: i=ramiro.oliveira@advantech.com; a=openpgp;
 fpr=B53649E0D19BC99812A1E862CEEDD0A7BCBDB009
X-ClientProxiedBy: FR4P281CA0179.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b7::9) To TY0PR02MB7150.apcprd02.prod.outlook.com
 (2603:1096:405:8::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TY0PR02MB7150:EE_|JH0PR02MB7480:EE_
X-MS-PublicTrafficType: Email
client-request-id: eed87f5f-6655-4e6a-80ca-ac45318ca7e3
request-id: b972bd0a-f542-4dc1-e186-08df547fa05e
X-MS-Office365-Filtering-Correlation-Id: b972bd0a-f542-4dc1-e186-08df547fa05e
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|7416014|366016|52116014|23010399003|376014|22082099003|55112099003|18002099003|38350700014|261026121527099003|261026140227099003|56012099006|261028144727099003|261022115727099003|261022075727099003|261022105027099003|261021135927099003|261021121427099003|10067099003|261102123227099003|261009221227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 1ryhrmFIVna3+0kNG5K0ayyusIW/ORX4wDnhUlhGs2iSguYDPqkzNnhiC+svzL+Wp/v6+/m2v2Hy1A88oDY+hqNWZW81xYMvZT89ryL3Swks6w2zWdLPGvuiM0cEgUWmtgluxOi9/VP/G0B3Mb26ggWjLrBnSeUTuk+jYioXU+O1A4qnYqVVPogGZghkU2Ne1T7C0TD6lNsX9vRRzIp9uT2bdWz9Qk7JbrEo/rJetcjrLGCfRNG8lWXsWGCInN2vOuvMO5UHpcE0DBglOVyUdsJQpbw7RF2tAPZ1Hi18LshzBeq6mF8UJ1x3bQ5r+2N0KqWvTcvFuC01XuilDv54e5El4/dl5ZiRQ0UoYO6hTl+LEOSYRdnWrvtOiG9Imcw0pDxVi/FLXjgfgs9JUmxhZybq4S/JQWMlNMG5CmMrk9zJ9MgyiPkaerQDnoTqDh1tMc/jk0UKFGID+rbhA9643yM+M+dh2E09iedeUVx4aRZ4zyV76dqvAD5OP7SFryoxADoxzlSv5VjlZp7oL42NrL7oykT2AxsbUAKHcEyjCistD1X15W4G1OjmoF55phEkfT0BQP9OsGNDDcQ4LQClg92ecogUeFsKPcgRgaFllyuZno4hKqjagGkkYbkbJI2xVy/GCsTGBViAHXkctLXtsDpvIKUx438YZgNyaTcj3hQ6K2sQFLyiIvuQqNuRndJCVnTM+pr65J9hHlAGEajPssGHoJveuLRbHK9ZTVTZl8Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(7416014)(366016)(52116014)(23010399003)(376014)(22082099003)(55112099003)(18002099003)(38350700014)(261026121527099003)(261026140227099003)(56012099006)(261028144727099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021135927099003)(261021121427099003)(10067099003)(261102123227099003)(261009221227099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TjFOaUsvVzBUOEFqSXhZcmxhYWR6WEc5QmJKTHc1eW9wdTVWNnIyeXVNOHJC?=
 =?utf-8?B?WGpFeFNqZlBXbjNnWXZGVHlkdTJXdjlNS2wvclFEcm5HUHo0VnB4ZmswZW1Q?=
 =?utf-8?B?bTFsckIyaHRrTjJqbVMybHZETDFjWlp2Q01QWW8xcE9YeVZqRU9uOHo5SUkw?=
 =?utf-8?B?MFdZNmR3WXRTQllKWWhjMHgyTm9MMWpEbVdZVm9aMjEyWGg4cHk2blFRM1VH?=
 =?utf-8?B?MUpYRVE5dXVpYXg0UHRFUXdyM1J0OEJYSzNra0lUSExyZDVyT2IrUjZXalZp?=
 =?utf-8?B?d3pvUWhTYjJQMmdNT1ZROFB3VnBsTEViSWg0cHp4V2tYc2xZdVJ2OFdRL1hM?=
 =?utf-8?B?T0JPOUxtTUtSUFdsTnFmMzBqOWp4UnJ6bGRjSmgvY1hLR1RQTWQvbHArR2Yw?=
 =?utf-8?B?TklTZ0RFd0FyZzVvOXUxNXgzc0RxUVF0aDk0OUkySkJKMGJ0K3pMVDJ2aXRm?=
 =?utf-8?B?c01KZW9LTytMbHl0WVNFblBPM2NHd0xGWkQ5UE9ZYzBsMnAyTi80YTBhVmR3?=
 =?utf-8?B?Wmwvb1lURWRZTnd5N09tQ3U1ak44YnRHN3pHSDR4cW5ZbUdCUk90L2F1VUgz?=
 =?utf-8?B?SUIxdThFeE9EWjNzaWNUZ1RTVXhmYzRRMzlQOE4xZmlPWkFkWENab25iVmw0?=
 =?utf-8?B?ejlZRjlaYXdYYkJ1YmVncyt2YjdEM3VaWkJuRDMzYkNVNC9IVVE5ZUFjeWZw?=
 =?utf-8?B?QWFIYlZuYWxOSkFmK2lDTmRkSkd6YWI3R0UrZ2hIc284N21PMUcwSnpXZ1pM?=
 =?utf-8?B?R0RMT1ZaZi9zNWVJb0M1Q1FwK1RMSDZqV1hrRzI1TWhHVlFwVHBrNmNZci9W?=
 =?utf-8?B?Mk1YWUtVOTFzUnpOaFBxR0tNK01xeGRieElobCtWdVY4UmlxK1pzeVo4QlZY?=
 =?utf-8?B?TFNuSjZ3L01iOXpFUXhZSllpN0ZJdSs2THVMSFk1eTRLWXcxTmNNTEF3WWVs?=
 =?utf-8?B?RndkNmVWdm8zMC9LK2hiM3lJUHFRbWphL2RQd1I5VmxSaGJQTVFqekJkR2or?=
 =?utf-8?B?NkFTWWVqcU9OZjlRaVF1OE85azAzdFF4cXpQbnZ3TVlZN3lsYXN6QUhuUmlt?=
 =?utf-8?B?UDFVZkpIQVYzeWVFM0VTbXJFV3dyU09BRm1QdHdXWHpDQWpoVlo5Q0dtNGhC?=
 =?utf-8?B?NnE2RXA2TDRCcVBGTmJ0bjFFWkZIYVgvdk5QWXl1dyt6YU9QbXBZeUQxay96?=
 =?utf-8?B?bk02L0pUNmNkbEgvZXBCcGduOURnSWdiZng3aHp3aFV3OHFWME1zMXN6SDI3?=
 =?utf-8?B?ckJIU01TNjlvNzJ4em04RHJHV005WFdOMzV4RGczVWJvT0IrVC9idXVhS3Bm?=
 =?utf-8?B?ZTRXZDZrais0TU1lTEEzTllCdXdoKzBwN2QzVk5CL1dibElGVWk3c2VTSUJC?=
 =?utf-8?B?OTRicm5nN2F2a2tlR092Uks2SlJDRXo3OGdPaE1LV1NFaHM2MFZ5WThtVk0w?=
 =?utf-8?B?Rk5ibGZILzU2aEtoWEk1bXZzQTcxdnhzZW5tK0c5c0ZCR01jMDBuTDdXSUR6?=
 =?utf-8?B?V3l3citzT0lJdmM5OGNkdWg2QXViREZ6aVBpQzRteUFRQUhCdmVzWW5zalp2?=
 =?utf-8?B?T2FYemF0WDJxQTZ6UG15ekZUZkV3a1hJNEhYeDcwM1hXb1UwMVdRU1Zsa1hL?=
 =?utf-8?B?dlJycjZoSHRpekY2dHdoUlhmT3JDNlM2YlpkVFREWFBZL1ZrU00zbnovalQr?=
 =?utf-8?B?bkpvUHFuV0Qya2M0K0ROTm5rSVNRYytneGRRL29BZXE0aFFYSmp6SW9KazZR?=
 =?utf-8?B?T2s2QmRoUjNLTDV4OTRxWFNDc0dFTzBnbFAxaDdnZTJDUTZmendPMlc2bmZT?=
 =?utf-8?B?VTdvSlp0emFLRkJ6TG9WemRXNXJRTU1uMVN2Y2VvTGk5S1o2TFZhVDFRcWJu?=
 =?utf-8?B?UE54NVJlT3BZNTFxY0xKUzlqUngrb0Z2WTEvRmRVTytrYWtyRlE2WFZEWFFl?=
 =?utf-8?B?U0R3ZHdNeVRERE90T2NKRUxNYW5XT2xNWkxnQlpMMG1uVEM2ZHhKeWJnOFl6?=
 =?utf-8?B?VFFXZkNicjFDSW03MFFoRlgxaUtBTU5zaHlWdzZLeEJkYlJ5QlBLOGJiM2t5?=
 =?utf-8?B?OVFZbGtUcGFOWkZQVklxa2F4SnJWOHZZejhCemt6N1pMUUsrb2NjZUJHdWd1?=
 =?utf-8?B?aFhsREFqcE5YVFhCcndkcXBobDdobUFxdDd6elBQWFA0dkZtRmhzUGNaRTQy?=
 =?utf-8?B?QW4zT2RLM21pZmVUT21DMWQrUml4b1FPZjlOUnNrblJ2L0dmVWFoWjJnTUJZ?=
 =?utf-8?B?Rk1IYXFiYlNYOEVZNm83MGF2cUZKbStuNVVkaWN1UVRVZy8zMU5TQmhDNHNs?=
 =?utf-8?B?eE81ajVic2FBSnFKV3ZrazZMUldFTXd3TmtaV21wUUlRRTBGMTFkMFZkOXVB?=
 =?utf-8?Q?g3sRk+kDXAdJrBos=3D?=
X-OriginatorOrg: advantech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b972bd0a-f542-4dc1-e186-08df547fa05e
X-MS-Exchange-CrossTenant-AuthSource: TY0PR02MB7150.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:32:03.9294 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: a77d40d9-dcba-4dda-b571-5f18e6da853f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hl6w7GLIrDc/l29+NoIzLWseVZ1skhU8nH8SNN9N8c5EixCGwKb8IAkvb2hlKBeWNT2iY6ntJcZGqsLQw4B5hc91iuBuUoItBZm8qFljiTA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR02MB7480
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

Add a watchdog timer driver for Advantech EIO embedded controllers. It
communicates with the embedded controller through PMC operations via the
eio_core framework.

Designed as a child driver of the eio_core MFD driver and is automatically
probed when the core driver is loaded.

Signed-off-by: Ramiro Oliveira <ramiro.oliveira@advantech.com>
---
 MAINTAINERS                |   1 +
 drivers/watchdog/Kconfig   |   7 +
 drivers/watchdog/Makefile  |   1 +
 drivers/watchdog/eio_wdt.c | 689 +++++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 698 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index e5cb7a68e411..e070a00bdcfd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -650,6 +650,7 @@ F:	drivers/hwmon/eio-hwmon.c
 F:	drivers/i2c/busses/i2c-eio.c
 F:	drivers/mfd/eio_core.c
 F:	drivers/video/backlight/eio_bl.c
+F:	drivers/watchdog/eio_wdt.c
 F:	include/linux/mfd/eio.h
 
 ADVANTECH SWBTN DRIVER
diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
index 9902867b38e0..e8694da3406c 100644
--- a/drivers/watchdog/Kconfig
+++ b/drivers/watchdog/Kconfig
@@ -265,6 +265,13 @@ config DA9062_WATCHDOG
 
 	  This driver can be built as a module. The module name is da9062_wdt.
 
+config EIO_WATCHDOG
+	tristate "Advantech EIO Watchdog"
+	depends on MFD_EIO
+	help
+	  Watchdog timer driver for the Advantech EIO.
+	  If unsure, say N.
+
 config GPIO_WATCHDOG
 	tristate "Watchdog device controlled through GPIO-line"
 	depends on GPIOLIB
diff --git a/drivers/watchdog/Makefile b/drivers/watchdog/Makefile
index a0cad5a06fd8..d7c786be2461 100644
--- a/drivers/watchdog/Makefile
+++ b/drivers/watchdog/Makefile
@@ -230,6 +230,7 @@ obj-$(CONFIG_DA9052_WATCHDOG) += da9052_wdt.o
 obj-$(CONFIG_DA9055_WATCHDOG) += da9055_wdt.o
 obj-$(CONFIG_DA9062_WATCHDOG) += da9062_wdt.o
 obj-$(CONFIG_DA9063_WATCHDOG) += da9063_wdt.o
+obj-$(CONFIG_EIO_WATCHDOG) += eio_wdt.o
 obj-$(CONFIG_GPIO_WATCHDOG)	+= gpio_wdt.o
 obj-$(CONFIG_WDAT_WDT) += wdat_wdt.o
 obj-$(CONFIG_WM831X_WATCHDOG) += wm831x_wdt.o
diff --git a/drivers/watchdog/eio_wdt.c b/drivers/watchdog/eio_wdt.c
new file mode 100644
index 000000000000..62610d84741c
--- /dev/null
+++ b/drivers/watchdog/eio_wdt.c
@@ -0,0 +1,689 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Advantech EIO Watchdog Driver
+ *
+ * Copyright (C) 2025 Advantech Co., Ltd.
+ */
+
+#include <linux/acpi.h>
+#include <linux/gpio/consumer.h>
+#include <linux/interrupt.h>
+#include <linux/irqdomain.h>
+#include <linux/jiffies.h>
+#include <linux/mfd/core.h>
+#include <linux/mfd/eio.h>
+#include <linux/module.h>
+#include <linux/reboot.h>
+#include <linux/uaccess.h>
+#include <linux/watchdog.h>
+
+#define WATCHDOG_TIMEOUT	60
+#define WATCHDOG_PRETIMEOUT	10
+
+/* Support Flags */
+#define SUPPORT_AVAILABLE	BIT(0)
+#define SUPPORT_PWRBTN		BIT(3)
+#define SUPPORT_IRQ		BIT(4)
+#define SUPPORT_SCI		BIT(5)
+#define SUPPORT_PIN		BIT(6)
+#define SUPPORT_RESET		BIT(7)
+
+/* PMC registers */
+#define REG_STATUS		0x00
+#define REG_CONTROL		0x02
+#define REG_EVENT		0x10
+#define REG_PWR_EVENT_TIME	0x12
+#define REG_IRQ_EVENT_TIME	0x13
+#define REG_RESET_EVENT_TIME	0x14
+#define REG_PIN_EVENT_TIME	0x15
+#define REG_SCI_EVENT_TIME	0x16
+#define REG_IRQ_NUMBER		0x17
+
+/* PMC command and control */
+#define CMD_WDT_WRITE		0x2A
+#define CMD_WDT_READ		0x2B
+#define CTRL_STOP		0x00
+#define CTRL_START		0x01
+#define CTRL_TRIGGER		0x02
+
+/* I/O register and its flags */
+#define IOREG_UNLOCK		0x87
+#define IOREG_LOCK		0xAA
+#define IOREG_LDN		0x07
+#define IOREG_LDN_PMCIO		0x0F
+#define IOREG_IRQ		0x70
+#define IOREG_WDT_STATUS	0x30
+
+/* Flags */
+#define FLAG_WDT_ENABLED	0x01
+#define FLAG_TRIGGER_IRQ	BIT(4)
+
+/* Mapping event type to supported bit */
+#define EVENT_BIT(type)	BIT(type + 2)
+
+enum event_type {
+	EVENT_NONE,
+	EVENT_PWRBTN,
+	EVENT_IRQ,
+	EVENT_SCI,
+	EVENT_PIN
+};
+
+struct eio_wdt_dev {
+	u32 event_type;
+	u32 support;
+	int irq;
+	unsigned long last_time;
+	struct regmap *iomap;
+	struct device *mfd;
+	struct device *dev;
+	struct watchdog_device wdd;
+	struct eio_dev *core;
+};
+
+static char * const type_strs[] = {
+	"NONE",
+	"PWRBTN",
+	"IRQ",
+	"SCI",
+	"PIN",
+};
+
+static u32 type_regs[] = {
+	REG_RESET_EVENT_TIME,
+	REG_PWR_EVENT_TIME,
+	REG_IRQ_EVENT_TIME,
+	REG_SCI_EVENT_TIME,
+	REG_PIN_EVENT_TIME,
+};
+
+/* Specify the pin triggered on pretimeout or timeout */
+static char *event_type = "NONE";
+module_param(event_type, charp, 0);
+MODULE_PARM_DESC(event_type, "Watchdog timeout event type (NONE, PWRBTN, IRQ, SCI, PIN)");
+
+static int pmc_write(struct device *dev, u8 ctrl, void *data)
+{
+	struct pmc_op op = {
+		.cmd       = CMD_WDT_WRITE,
+		.control   = ctrl,
+		.payload   = data,
+		.size     = (ctrl <= REG_EVENT) ? 1 :
+			    (ctrl >= REG_IRQ_NUMBER) ? 1 : 4,
+	};
+	return eio_core_pmc_operation(dev, &op);
+}
+
+static int pmc_read(struct device *dev, u8 ctrl, void *data)
+{
+	struct pmc_op op = {
+		.cmd       = CMD_WDT_READ,
+		.control   = ctrl,
+		.payload   = data,
+		.size     = (ctrl <= REG_EVENT) ? 1 :
+			    (ctrl >= REG_IRQ_NUMBER) ? 1 : 4,
+	};
+	return eio_core_pmc_operation(dev, &op);
+}
+
+static int wdt_get_type(struct eio_wdt_dev *eio_wdt)
+{
+	int i;
+
+	for (i = 1; i < ARRAY_SIZE(type_strs); i++) {
+		if (strcasecmp(event_type, type_strs[i]) == 0) {
+			if ((eio_wdt->support & EVENT_BIT(i)) == 0) {
+				dev_err(eio_wdt->dev,
+					"This board doesn't support %s trigger type\n",
+					event_type);
+				return -EINVAL;
+			}
+			eio_wdt->event_type = i;
+			return 0;
+		}
+	}
+	return 0;
+}
+
+static int get_time(struct eio_wdt_dev *eio_wdt, u8 ctrl, u32 *val)
+{
+	int ret;
+
+	ret = pmc_read(eio_wdt->mfd, ctrl, val);
+	if (ret)
+		return ret;
+
+	/* ms to sec */
+	*val /= 1000;
+
+	return 0;
+}
+
+static int set_time(struct eio_wdt_dev *eio_wdt, u8 ctrl, u32 time)
+{
+	/* sec to ms */
+	time *= 1000;
+
+	return pmc_write(eio_wdt->mfd, ctrl, &time);
+}
+
+static int set_reset_time(struct eio_wdt_dev *eio_wdt, u32 *event_time, u32 *reset_time)
+{
+	/* Calculate event time and reset time */
+	if (eio_wdt->wdd.pretimeout && eio_wdt->wdd.timeout) {
+		if (eio_wdt->wdd.timeout < eio_wdt->wdd.pretimeout)
+			return -EINVAL;
+
+		*reset_time = eio_wdt->wdd.timeout;
+		*event_time = eio_wdt->wdd.timeout - eio_wdt->wdd.pretimeout;
+
+	} else if (eio_wdt->wdd.timeout) {
+		*reset_time = eio_wdt->wdd.timeout;
+		*event_time = eio_wdt->event_type ? eio_wdt->wdd.timeout : 0;
+	}
+
+	if (eio_wdt->event_type && !eio_wdt->wdd.pretimeout && !eio_wdt->wdd.timeout)
+		return -EINVAL;
+
+	/* Set reset time */
+	return set_time(eio_wdt, REG_RESET_EVENT_TIME, *reset_time);
+}
+
+static int wdt_set_timeout(struct watchdog_device *wdd, unsigned int timeout)
+{
+	int event_time, reset_time;
+	struct eio_wdt_dev *eio_wdt = watchdog_get_drvdata(wdd);
+
+	wdd->timeout = timeout;
+
+	return set_reset_time(eio_wdt, &event_time, &reset_time);
+}
+
+static int wdt_set_pretimeout(struct watchdog_device *wdd, unsigned int pretimeout)
+{
+	int event_time, reset_time;
+	struct eio_wdt_dev *eio_wdt = watchdog_get_drvdata(wdd);
+
+	wdd->pretimeout = pretimeout;
+
+	return set_reset_time(eio_wdt, &event_time, &reset_time);
+}
+
+static int wdt_set_config(struct eio_wdt_dev *eio_wdt)
+{
+	int ret, type;
+	u32 event_time, reset_time;
+
+	if (eio_wdt->event_type > EVENT_PIN)
+		return -EFAULT;
+
+	ret = set_reset_time(eio_wdt, &event_time, &reset_time);
+	if (ret)
+		return ret;
+
+	/* Set every other times */
+	for (type = 1; type < ARRAY_SIZE(type_regs); type++) {
+		ret = set_time(eio_wdt, type_regs[type],
+			       (eio_wdt->event_type == type) ? event_time : 0);
+		if (ret)
+			return ret;
+	}
+
+	dev_dbg(eio_wdt->dev, "Config wdt reset time %u\n", reset_time);
+	dev_dbg(eio_wdt->dev, "Config wdt event time %u\n", event_time);
+	dev_dbg(eio_wdt->dev, "Config wdt event type %s\n",
+		type_strs[eio_wdt->event_type]);
+
+	return 0;
+}
+
+static int wdt_get_config(struct eio_wdt_dev *eio_wdt)
+{
+	int ret, type;
+	u32 event_time = 0, reset_time = 0;
+
+	/* Get Reset Time */
+	ret = get_time(eio_wdt, REG_RESET_EVENT_TIME, &reset_time);
+	if (ret)
+		return ret;
+
+	dev_dbg(eio_wdt->dev, "Timeout H/W default timeout: %u secs\n", reset_time);
+
+	/* Get every other times */
+	for (type = 1; type < ARRAY_SIZE(type_regs); type++) {
+		if ((eio_wdt->support & EVENT_BIT(type)) == 0)
+			continue;
+
+		ret = get_time(eio_wdt, type_regs[type], &event_time);
+		if (ret)
+			return ret;
+
+		if (event_time == 0)
+			continue;
+
+		if (reset_time) {
+			if (reset_time < event_time)
+				continue;
+
+			eio_wdt->wdd.timeout    = reset_time;
+			eio_wdt->wdd.pretimeout = reset_time - event_time;
+
+			dev_dbg(eio_wdt->dev,
+				"Pretimeout H/W enabled with event %s of %u secs\n",
+				type_strs[type], eio_wdt->wdd.pretimeout);
+		} else {
+			eio_wdt->wdd.timeout    = event_time;
+			eio_wdt->wdd.pretimeout = 0;
+		}
+
+		eio_wdt->event_type = type;
+
+		dev_dbg(eio_wdt->dev, "Timeout H/W enabled of %u secs\n",
+			eio_wdt->wdd.timeout);
+		return 0;
+	}
+
+	eio_wdt->event_type = EVENT_NONE;
+	eio_wdt->wdd.pretimeout = reset_time ? 0 : WATCHDOG_PRETIMEOUT;
+	eio_wdt->wdd.timeout = reset_time ? reset_time : WATCHDOG_TIMEOUT;
+
+	return 0;
+}
+
+static int set_ctrl(struct eio_wdt_dev *eio_wdt, u8 ctrl)
+{
+	return pmc_write(eio_wdt->mfd, REG_CONTROL, &ctrl);
+}
+
+static int wdt_start(struct watchdog_device *wdd)
+{
+	struct eio_wdt_dev *eio_wdt = watchdog_get_drvdata(wdd);
+	int ret;
+
+	ret = wdt_set_config(eio_wdt);
+	if (ret)
+		return ret;
+
+	ret = set_ctrl(eio_wdt, CTRL_START);
+	if (!ret) {
+		eio_wdt->last_time = jiffies;
+		dev_dbg(eio_wdt->dev, "Watchdog started\n");
+	}
+
+	return ret;
+}
+
+static int wdt_stop(struct watchdog_device *wdd)
+{
+	struct eio_wdt_dev *eio_wdt = watchdog_get_drvdata(wdd);
+	int ret;
+
+	dev_dbg(eio_wdt->dev, "Watchdog stopped\n");
+	eio_wdt->last_time = 0;
+
+	ret = set_ctrl(eio_wdt, CTRL_STOP);
+	return ret;
+}
+
+static int wdt_ping(struct watchdog_device *wdd)
+{
+	struct eio_wdt_dev *eio_wdt = watchdog_get_drvdata(wdd);
+	int ret;
+
+	dev_dbg(eio_wdt->dev, "Watchdog ping\n");
+
+	ret = set_ctrl(eio_wdt, CTRL_TRIGGER);
+	if (!ret)
+		eio_wdt->last_time = jiffies;
+
+	return ret;
+}
+
+static int wdt_support(struct eio_wdt_dev *eio_wdt)
+{
+	u8 support;
+
+	if (pmc_read(eio_wdt->mfd, REG_STATUS, &support))
+		return -EIO;
+
+	if (!(support & SUPPORT_AVAILABLE))
+		return -ENODEV;
+
+	if ((support & SUPPORT_RESET) != SUPPORT_RESET)
+		return -ENODEV;
+
+	eio_wdt->support = support;
+
+	return 0;
+}
+
+static int wdt_get_irq_io(struct eio_wdt_dev *eio_wdt)
+{
+	int ret  = 0;
+	int idx  = EIO_PNP_INDEX;
+	int data = EIO_PNP_DATA;
+	struct regmap *map = eio_wdt->iomap;
+
+	mutex_lock(&eio_wdt->core->mutex);
+
+	/* Unlock EC IO port */
+	ret = regmap_write(map, idx, IOREG_UNLOCK);
+	if (ret)
+		goto exit;
+	ret = regmap_write(map, idx, IOREG_UNLOCK);
+	if (ret)
+		goto exit;
+
+	/* Select logical device to PMC */
+	ret = regmap_write(map, idx,  IOREG_LDN);
+	if (ret)
+		goto exit;
+	ret = regmap_write(map, data, IOREG_LDN_PMCIO);
+	if (ret)
+		goto exit;
+
+	/* Get IRQ number */
+	ret = regmap_write(map, idx,  IOREG_IRQ);
+	if (ret)
+		goto exit;
+	ret = regmap_read(map, data, &eio_wdt->irq);
+	if (ret)
+		goto exit;
+exit:
+	regmap_write(map, idx, IOREG_LOCK);
+	mutex_unlock(&eio_wdt->core->mutex);
+	return ret;
+
+}
+
+static int wdt_get_irq_pmc(struct eio_wdt_dev *eio_wdt)
+{
+	int ret;
+	u32 hwirq;
+
+	ret = pmc_read(eio_wdt->mfd, REG_IRQ_NUMBER, &hwirq);
+	if (ret)
+		return ret;
+
+	eio_wdt->irq = irq_find_mapping(NULL, hwirq);
+	if (eio_wdt->irq > 0)
+		return 0;
+
+	eio_wdt->irq = hwirq;
+	dev_warn(eio_wdt->dev, "Using raw IRQ %u; consider adding IRQ domain support\n", hwirq);
+
+	return 0;
+}
+
+static int wdt_get_irq(struct eio_wdt_dev *eio_wdt)
+{
+	int ret;
+
+	if (!(eio_wdt->support & SUPPORT_IRQ))
+		return -ENODEV;
+
+	if (eio_wdt->irq > 0)
+		return 0;
+
+	ret = wdt_get_irq_pmc(eio_wdt);
+	if (ret) {
+		dev_err(eio_wdt->dev, "Error get irq by pmc\n");
+		return ret;
+	}
+
+	if (eio_wdt->irq > 0)
+		return 0;
+
+	/* Fallback: get IRQ number from EC IO space */
+	ret = wdt_get_irq_io(eio_wdt);
+	if (ret) {
+		dev_err(eio_wdt->dev, "Error get irq by io\n");
+		return ret;
+	}
+
+	if (eio_wdt->irq > 0)
+		return 0;
+
+	dev_err(eio_wdt->dev, "Error getting IRQ\n");
+	return -EIO;
+}
+
+static int wdt_set_irq_io(struct eio_wdt_dev *eio_wdt)
+{
+	int ret  = 0;
+	int idx  = EIO_PNP_INDEX;
+	int data = EIO_PNP_DATA;
+	struct regmap *map = eio_wdt->iomap;
+
+	mutex_lock(&eio_wdt->core->mutex);
+
+	/* Unlock EC IO port */
+	ret = regmap_write(map, idx, IOREG_UNLOCK);
+	if (ret)
+		goto unlock;
+	ret = regmap_write(map, idx, IOREG_UNLOCK);
+	if (ret)
+		goto unlock;
+
+	/* Select logical device to PMC */
+	ret = regmap_write(map, idx, IOREG_LDN);
+	if (ret)
+		goto unlock;
+	ret = regmap_write(map, data, IOREG_LDN_PMCIO);
+	if (ret)
+		goto unlock;
+
+	/* Enable WDT */
+	ret = regmap_write(map, idx, IOREG_WDT_STATUS);
+	if (ret)
+		goto unlock;
+	ret = regmap_write(map, data, FLAG_WDT_ENABLED);
+	if (ret)
+		goto unlock;
+
+	/* Set IRQ number */
+	ret = regmap_write(map, idx, IOREG_IRQ);
+	if (ret)
+		goto unlock;
+	ret = regmap_write(map, data, eio_wdt->irq);
+	if (ret)
+		goto unlock;
+unlock:
+	/* Lock back */
+	regmap_write(map, idx, IOREG_LOCK);
+	mutex_unlock(&eio_wdt->core->mutex);
+	return ret;
+}
+
+static int wdt_set_irq_pmc(struct eio_wdt_dev *eio_wdt)
+{
+	return pmc_write(eio_wdt->mfd, REG_IRQ_NUMBER, &eio_wdt->irq);
+}
+
+static int wdt_set_irq(struct eio_wdt_dev *eio_wdt)
+{
+	int ret;
+
+	if (!(eio_wdt->support & SUPPORT_IRQ))
+		return -ENODEV;
+
+	ret = wdt_set_irq_io(eio_wdt);
+	if (ret) {
+		dev_err(eio_wdt->dev, "Error set irq by io\n");
+		return ret;
+	}
+
+	ret = wdt_set_irq_pmc(eio_wdt);
+	if (ret) {
+		dev_err(eio_wdt->dev, "Error set irq by pmc\n");
+		return ret;
+	}
+
+	return 0;
+}
+
+static int wdt_get_irq_event(struct eio_wdt_dev *eio_wdt)
+{
+	u8 status;
+
+	if (pmc_read(eio_wdt->mfd, REG_EVENT, &status))
+		return 0;
+
+	return status;
+}
+
+static irqreturn_t wdt_isr(int irq, void *arg)
+{
+	struct eio_wdt_dev *eio_wdt = arg;
+	u8 status = wdt_get_irq_event(eio_wdt) & FLAG_TRIGGER_IRQ;
+
+	if (!status)
+		return IRQ_NONE;
+
+	return IRQ_WAKE_THREAD;
+}
+
+static irqreturn_t wdt_threaded_isr(int irq, void *arg)
+{
+	struct eio_wdt_dev *eio_wdt = arg;
+	u8 status = wdt_get_irq_event(eio_wdt) & FLAG_TRIGGER_IRQ;
+
+	if (!status)
+		return IRQ_NONE;
+
+	if (eio_wdt->wdd.pretimeout) {
+		watchdog_notify_pretimeout(&eio_wdt->wdd);
+	} else {
+		dev_crit(eio_wdt->dev, "Watchdog expired, rebooting\n");
+		emergency_restart();
+	}
+
+	return IRQ_HANDLED;
+}
+
+static int query_irq(struct eio_wdt_dev *eio_wdt)
+{
+	int ret = 0;
+
+	ret = wdt_get_irq(eio_wdt);
+	if (ret)
+		return ret;
+
+	dev_dbg(eio_wdt->dev, "IRQ = %d\n", eio_wdt->irq);
+
+	return wdt_set_irq(eio_wdt);
+}
+
+static int wdt_init(struct eio_wdt_dev *eio_wdt)
+{
+	int ret;
+
+	ret = wdt_support(eio_wdt);
+	if (ret)
+		return ret;
+
+	ret = wdt_get_config(eio_wdt);
+	if (ret)
+		return ret;
+
+	ret = wdt_get_type(eio_wdt);
+	if (ret)
+		return ret;
+
+	if (eio_wdt->event_type == EVENT_IRQ)
+		ret = query_irq(eio_wdt);
+
+	return ret;
+}
+
+static const struct watchdog_ops wdt_ops = {
+	.owner		= THIS_MODULE,
+	.start		= wdt_start,
+	.stop		= wdt_stop,
+	.ping		= wdt_ping,
+	.set_timeout	= wdt_set_timeout,
+	.set_pretimeout = wdt_set_pretimeout,
+};
+
+static struct watchdog_info wdinfo = {
+	.identity = KBUILD_MODNAME,
+	.options  = WDIOF_SETTIMEOUT | WDIOF_KEEPALIVEPING |
+		    WDIOF_PRETIMEOUT | WDIOF_MAGICCLOSE,
+};
+
+static int eio_wdt_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct eio_wdt_dev *eio_wdt;
+	struct watchdog_device *wdd;
+	int ret = 0;
+
+	eio_wdt = devm_kzalloc(dev, sizeof(*eio_wdt), GFP_KERNEL);
+	if (!eio_wdt)
+		return -ENOMEM;
+
+	eio_wdt->dev = dev;
+	eio_wdt->mfd = dev->parent;
+	eio_wdt->iomap = dev_get_regmap(dev->parent, NULL);
+	if (!eio_wdt->iomap)
+		return dev_err_probe(dev, -ENODEV, "parent regmap missing\n");
+
+	eio_wdt->core = dev_get_drvdata(dev->parent);
+	if (!eio_wdt->core)
+		return dev_err_probe(dev, -ENODEV, "eio_core not present\n");
+
+	ret = wdt_init(eio_wdt);
+	if (ret) {
+		dev_err(dev, "wdt_init fail\n");
+		return -EIO;
+	}
+
+	if (eio_wdt->event_type == EVENT_IRQ) {
+		ret = devm_request_threaded_irq(dev, eio_wdt->irq,
+						wdt_isr, wdt_threaded_isr,
+						IRQF_SHARED | IRQF_ONESHOT, pdev->name,
+						eio_wdt);
+		if (ret) {
+			dev_err_probe(dev, ret, "IRQ %u request fail: Disabled.\n",
+				eio_wdt->irq);
+			return ret;
+		}
+	}
+
+	wdd = &eio_wdt->wdd;
+	wdd->info = &wdinfo;
+	wdd->ops = &wdt_ops;
+	wdd->parent = dev;
+	wdd->min_timeout = 1;
+	wdd->max_timeout = 0x7FFF;
+
+	if (ret) {
+		dev_err(dev, "Init timeout fail\n");
+		return ret;
+	}
+
+	watchdog_stop_on_reboot(&eio_wdt->wdd);
+	watchdog_stop_on_unregister(&eio_wdt->wdd);
+
+	watchdog_set_drvdata(&eio_wdt->wdd, eio_wdt);
+	platform_set_drvdata(pdev, eio_wdt);
+
+	ret = devm_watchdog_register_device(dev, &eio_wdt->wdd);
+	if (ret)
+		dev_err(dev, "Cannot register watchdog device (err: %d)\n", ret);
+
+	return ret;
+}
+
+static struct platform_driver eio_wdt_driver = {
+	.probe  = eio_wdt_probe,
+	.driver = {
+		.name = "eio_wdt",
+	},
+};
+module_platform_driver(eio_wdt_driver);
+
+MODULE_AUTHOR("Wenkai Chung <wenkai.chung@advantech.com.tw>");
+MODULE_AUTHOR("Ramiro Oliveira <ramiro.oliveira@advantech.com>");
+MODULE_DESCRIPTION("Watchdog interface for Advantech EIO embedded controller");
+MODULE_LICENSE("GPL");

-- 
2.43.0

