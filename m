Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A192606A695
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XfxSeRnq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D097810EDA0;
	Mon, 30 Nov 2026 08:43:27 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010018.outbound.protection.outlook.com [52.101.201.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD02410EDA4
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:43:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yDHNosCHTofP0BF+oWORdoRPFniQny0sSxIMxktTGjGumdB4PQtBsW0vEb01J/jmUA3MeFM0MunEOt7F77Cm10J0NzDdCwY9l2TQtykL3PQhCxKzRxtl/SthalEApI1fPnx3WtaY3I4Rlbvzf3kRUy5M+M8tgC93yT81MgzHpdtz1TDMiODkSxzWLrLst7GYDhl5WihOObg9nQl/8ZCgKXFxS6a3OwUdtq9KlX9Rrri8vxg6x1vafWOtyfYUO8E09BIbqeSbi5nJNbL09hwpLd1BDZLm6mo/D0kCzCur4sCl06Ljd+ohRyYCZTfPZIfaqzxhrPg6LYq+ybtONTwfow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5zQNywDrEbIaqBwnEVb96gu7fwTK6YhW+DLVXJzh6Wk=;
 b=fut9M07N0qMdym57kfIZIhhvxWw5WSTrnfdH9R9qiJFZhOYwYRY04UpV9CLcCagH2Q2qwNPwxy1bLbDw+bFMDtzCBHXswZrH3X/nQ4KGgtYBTrafRie63pDhD1yqnsR5JMtLaIp5xiEgYYQvC4X7zk1F6gVghLG7eSDfDrWZepTPl3NppFgwtg9XXMBc2qT73TX7hFt7ctuOWJdcp19LmUHfPVKFBVJjg+cwGvFjLf+LJpsPqOhmyKAJ2AUFpTmhDFftvvBy9ASGixzEi1vqKU+d14llCoDl/cWcu0+3YZLG8dlV/7jm3Js4jPjr3apy/T/C3v77nYSyBQdWduwB+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5zQNywDrEbIaqBwnEVb96gu7fwTK6YhW+DLVXJzh6Wk=;
 b=XfxSeRnqfoahUHbWu0XBJo9zr8Qp2uTmjy3FV/bpNmk1cgkQNvp1l8cx+sn0nW0KoYpooz9u9ivIMrU4yN9XytThWMDGwKet5lU4TcBwJ16fV0d8eLt4tBrnnKFDqQtSiFigBi2MCqntbMuhXUQSrh6NVDLYEM/UVXJ1NAcuprFDsWMuWdJedP2TSYbINtXCitPDVs7VGQNViwxqkaHfNUZBmqrd8cWyq+FEwzy4+ZXoTkNa3PxOEfbvXKLbWCi8RDgRvMUvksJ6HXLosSlyu8CsVXGpEKGhQUiQ/o10BwzwYNE5Zf+RXnrL8sqICgzsLs2VePhBZxzCj3pMrRRRjw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS7PPF5A996E821.namprd12.prod.outlook.com (2603:10b6:f:fc02::946)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:42:53 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 08:42:53 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 17:42:33 +0900
Subject: [PATCH v3 07/11] gpu: nova-core: gsp: logbuffer: add
 RetainedLogBuffers::is_empty()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-r000-staging-v3-7-55aceca8e958@nvidia.com>
References: <20261130-nova-r000-staging-v3-0-55aceca8e958@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v3-0-55aceca8e958@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYWPR01CA0041.jpnprd01.prod.outlook.com
 (2603:1096:400:17f::16) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS7PPF5A996E821:EE_
X-MS-Office365-Filtering-Correlation-Id: 6cde2a76-3912-419e-e9f6-08df4ebdec77
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10070799003|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: iASJZ500rDo/8rwGZgVRhaTE08UTPY2Ezm3ZAfgGfoObemBiu8Ss8HBvABd9qSGCB4b5+sxwDU01K6fmyXR4ezLmkEwzEUDO8QzO8NLCNdMGiy8CpEiD5o5mMeCB994OZ5om7zXAndTJqWOiuwTLLfq6mNl8a6yxlMBq0Op6uH1IGek1xguUHEkeEYBgUpW+Xkg/5CC9lbWXywibOBsXURifYAZsp9eZR2zcap3+SNKovyGPpV4hUJeA1xBqCXM4oReMzI/3K9Ot17zGcBNjJVVxQPRSrcx3f13phlDtvWm23gJSCCTQ3v6rjT3XKjijgzrcodQUu9Jk5yNfvM+9ObEk/HGoA4VTreJMgH1iVKYQDxTJjRcpsB42Ep5DPD6+IAjv4WHV+0VmOO7MI7xd8tYkCXpORe8vke8WnU/U9vv3pdasusRK9PRps/DFrAeiSR2X+zS7MuCgSbPpS1v2fBX2cpDP7fHk3LQxPgRfvlmrGry0WtpasamSDRf8l4+FkzdEQE7a6qLw3hY47I3LBCKIewK5p4pG6T56D+KWNMmf3T+2WRCAenMbhuVFFjyh/RRrjHJ50VV754Eg9hwvR6DAMzoJuM+7l+z/ywnQZGnQqYsEKDH0WFwj2oOeJZqxYeVHLl1gPfk+mRyGLmFaJlKkR3aW2MQ4dqIZ5l0/Vkc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10070799003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q1JTamR6UW5IMGJwZ1dVNE1DRWNBU1N5R3VhMW9qSFFTUVlsOCs0T1hVamQ4?=
 =?utf-8?B?VnFCMXQ3RURjcldONTZyekFXOEQxQ29yOUlrTVdORy9hMnFRekNXN2NWSFlE?=
 =?utf-8?B?OWgrdmh2Y2lSb1pYdmZWUzNUQ01zeVNWSUNNVjZyOXIvVm9KVVNNM2FRL2ZH?=
 =?utf-8?B?VGFIVVNEcE5jSHJuYU5wUFpmRWhDdDE2TTVvVUpHckhNSEdXckZtRnpKQnJq?=
 =?utf-8?B?ck9iTW8xSjczZmRYdU9ocVVHYTBiN015Qml5T1ZpaHlYR2NDOXRMTWUyeXFD?=
 =?utf-8?B?TXZTUlNqV2d1WTRiRGY2ZUxUMVdRTVY4dTF6SllhYVdwa2d6YU8vYlhVVEpP?=
 =?utf-8?B?UFk3a1ZCazdhbkI1NTR1K1o5R20vOHU1VS90V0Y3cUpYeGQrVlBpb3FkN3By?=
 =?utf-8?B?bHpNZ1dIckRlMlQ2VGpZNi9vK0FhcXREMmVMZ2c5cmZjVGZWdkFrSjcyZXZH?=
 =?utf-8?B?czJZZWh1bGFOc0tJM3I2bDU0Wm10cVVzYUUwZTJZYzhxUjVkRXIwdFJiTGI5?=
 =?utf-8?B?UDc1SFEwVkQ1WlVrTWdVc1lMVThMKytNOEdjSEpDdHp0bmZCcUg5MDhwRFZO?=
 =?utf-8?B?YVBFVi91TEIrV2RMS0xyeE9aQk5wZkVvMExMeE1IM3RoMGRNVjlPeFdWQVpS?=
 =?utf-8?B?YzAxL0hMUWdtVHluMTlsWGViRGc4QWRHMWpWSnFQYkNNWHg3ZVZqOG84NXRL?=
 =?utf-8?B?Q1YrRlV1cnFPSGRDamxFV1VuK0F3dGJzaFN6a0JpNmNBNmJINFkvdVVTcU96?=
 =?utf-8?B?c3ZQOWY4VGxFeEdPbGloV1JPN3EwWmZFUGVxcjdnWGtQSTRVRTlreGZDQXlJ?=
 =?utf-8?B?QmNONktNVGptcjRvTVZFZlJnemFQVUtzYXJSeERBR1dBa3l0SXpiS0pqbkk1?=
 =?utf-8?B?TmVheXAzZjUwRXQ1em5SVHJwRmtKV0JHMitXVytyQ1IvcVl0ZVBMOGtsZ1FI?=
 =?utf-8?B?RmZ1SkFKVlAwOVd4Tm1Wb2t2dFR4N2NLY2FrRjhrOEE2ZC8yU3BWNU1aVnpR?=
 =?utf-8?B?Y2hsVCtEUTB5M3lUcFNzMEU3dFk2eHo0aDBwU3EyZjUvV1RPdHEweHdILzdt?=
 =?utf-8?B?NWI4NENyQTl2cS92bVhXZ2J5QmFyeG5IMjNFNFErVmc5YVRSdjIyRDlJY3ds?=
 =?utf-8?B?czZ4bFNzSDk2MGJmNVE2R1EwNnNmL1VHTnhFU2hGMWliZGFuTzlZUzFnTU9v?=
 =?utf-8?B?L1hwa0JtNVpNbEUyeFQ2cHJEUlNXcmdGVEJ1TGZNYnhsRWdHcFlwWlZ1R1ZR?=
 =?utf-8?B?elhJNmFENDdZZTlYRHkrTnZ6Wk5Xb1NJaVVUOTR1b1pFU29GMEZsNE9TWDVT?=
 =?utf-8?B?dHVLdmVGUHNlc3Q5Yk4zU0tMSVdOemJnQnoyWjUrdnFhWmNPMWNsWUNSUWU5?=
 =?utf-8?B?bzVETkYzektCb3NSUEpReDZWcVVOanJ6Y3B3cmszc0NBam8xWlUzLyswN0xr?=
 =?utf-8?B?ZmNxWTB2RG43aGRrbXk3Skd4M1BWc1prVHlBaVBNN1VnRWowSzlEQ3h2WUt5?=
 =?utf-8?B?OVpjTnViUGQwMWhyeTYxN2EzVHNDckRUU09McXFYT0hhL0ZuZ09rbmlCenVR?=
 =?utf-8?B?d1pMTW9BaEdhdkNDSk84NFBmbGtIL3AwUFZmRXdFVENWc0dJVVVuUjVBeTRC?=
 =?utf-8?B?WjNEU1ZLTkcyUVlMWDZWZ0ppMk41UXlFaXdoN0JzbzlZK2NOZlFTWWpHTG1U?=
 =?utf-8?B?d1YwZnpiUERlRUdqNU5NZTJBbGNNclVKdW5PODV3MjJxN2tWbnpxakdLQi9w?=
 =?utf-8?B?eTlTUkJCWm5qeUc1ell4cWNjMjF5MjZrVWc1U3ZRZi93ZkpRN09HMEVubE50?=
 =?utf-8?B?bkl6TDhHV2drTEN4RnU3WEgyN254VFJhQ2s4TURMWnNKTFZTSW5XaEU5QlBC?=
 =?utf-8?B?ZkgyRnNRWnZNR1g3emZrTWdaeXMzaytUVnVWSE9NVmFNeTBSMFlVL25YT0JP?=
 =?utf-8?B?ZHl4SWx5dlpNUy9KVXRSMlVtVnEwRjhWUXZ2ZWoyQ3lhTVBpSnVUMTN5cWpp?=
 =?utf-8?B?bGovNThSelk1VzVMa3ZkbC9sOHU1bnlKKzFzUExWaDM2dkJHaWFWaFVKZFZP?=
 =?utf-8?B?L1ZoOEZybzJNZmt2akRlRlpPcy9tS0ppUkNqbVZsRVhwTFo5RGw2M2RWeFlv?=
 =?utf-8?B?M0ExclhTU2RORnF4dGplS29WbzBJVEpyT2NTS3lKUFRCYmtVRzl5U0xRUEw0?=
 =?utf-8?B?OHAwVWhtaFhTYmRBaFdqVjBTUjZ0Q2M0b2YvUUFTVWhjRUlOVzBZZEQ2eCs5?=
 =?utf-8?B?WEJJZ1MvUlpnRGlxLy9tTG9nYmVZRlJ2SUV1Tk9mc2creXBRYWdtY0dDOWh6?=
 =?utf-8?B?ZUQ1RmlZbm1HemQxaWdibW9MVUZna0ozYW8xbFhTRTZuaDMwRmdhdDJTVEZH?=
 =?utf-8?Q?Yrpzz+JS+ba848c8Tt75WmbzD/nb4WuvhT2OLYR2W4lFP?=
X-MS-Exchange-AntiSpam-MessageData-1: L8LmW0bXAWGm4g==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6cde2a76-3912-419e-e9f6-08df4ebdec77
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:42:53.3909 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: meyrPw6OJTDJkS+hKZvv3M5x4ZdtGnepZE8JvaILMZgjkLg3T7FFQTByWX2RALyWCXAT3nYc6ABPU15J9teB7A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PPF5A996E821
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: John Hubbard <jhubbard@nvidia.com>

Move the check for retained logs that the GSP never wrote to into a
helper, so that it stays in one place when buffers are added.

No functional change.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/logbuffer.rs | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/nova-core/gsp/logbuffer.rs b/drivers/gpu/nova-core/gsp/logbuffer.rs
index 4aba4919d110..124e6aee2c63 100644
--- a/drivers/gpu/nova-core/gsp/logbuffer.rs
+++ b/drivers/gpu/nova-core/gsp/logbuffer.rs
@@ -161,7 +161,7 @@ fn retain(&self) -> Result {
             logrm: self.logrm.snapshot()?,
         };
 
-        if logs.loginit.is_empty() && logs.logintr.is_empty() && logs.logrm.is_empty() {
+        if logs.is_empty() {
             return Ok(());
         }
 
@@ -207,6 +207,20 @@ struct RetainedLogBuffers {
     logrm: VVec<u8>,
 }
 
+impl RetainedLogBuffers {
+    /// Returns `true` if the GSP never wrote to any of the buffers.
+    fn is_empty(&self) -> bool {
+        let Self {
+            name: _,
+            loginit,
+            logintr,
+            logrm,
+        } = self;
+
+        loginit.is_empty() && logintr.is_empty() && logrm.is_empty()
+    }
+}
+
 /// Copies of the log buffers of all GPUs that are no longer bound.
 pub(crate) struct RetainedLogs(KVec<Pin<KBox<debugfs::Scope<RetainedLogBuffers>>>>);
 

-- 
2.56.1

