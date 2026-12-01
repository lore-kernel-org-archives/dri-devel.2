Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E34606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Gyd4ZO67
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6630910E123;
	Tue,  1 Dec 2026 07:01:01 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010052.outbound.protection.outlook.com [52.101.46.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74F3810E123
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 07:00:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=apwcPOKKV0BYOETKGfkvYNrixjK+JYrm72SFwqsC2WBmjcAyh7xy5sgzAkzJVPnU4YqOa0zMPtxrvPl8yx5fB+1zWJvOUt4lGoITheDyednnBSyP0wjnJdJpuCAFVtegGfvZhiq9hBSKT59XMXqGvqz8ADDdyDDrdqsXleuPhlDdsSEoYT49rwjuf4uetPX31SCOahmyB53TIMTMYj2ccc/194XPwz+SbmVi6doMBO2teT4mwYOydnnsnNs4HDK4uZtnoHtyC0t0CusPl9IPcaGvYm/R3AFbe6gaAVyAnZyx50tMZn3jeQ/cjIAgfM1ukEHJERX+Z4g4eqGF/ih4Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FDr+5xd+srehx6KuQgOGJbXhfNMgouTN+87SbhezSP4=;
 b=j1IROpO30VAgI4w0gMYmuykgk+tcvxuMgfezsbaNssjTjkc61V0btaT/yX53B9jy6eN7ZIrSHA18V+zBK3tRQ90EaYtp7w4Vd3IMS7t7rk+zRvRrvS3mRQXF3IlZRZsMFsZKOnsF2wL5c+T7WEWq7OAM0iPB8fTvUkPAWghqZFQLBxdUCq4cMKxXpLs29THIzn0CI25qV/rhkjjzWvFZiRzt6Z+HyxykZR7UpyacZkW6f7FMmITpCsWRjZNVnUHTQLqn5dUW5JePaMQU5NoMjVEKH0P/jf3ECioRcJUvzi9VGCL5/Y1cLxBn0+Dv50S8htVkl0RstZZADVpAs0LTYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FDr+5xd+srehx6KuQgOGJbXhfNMgouTN+87SbhezSP4=;
 b=Gyd4ZO67WNnGUfmn+oPwGu3UOy7SJdE3DooOTTVV10AY3PzI6ciugPXWppt6GsIXjPz+BmzX/11TKz7okQ6mtVofmqd+y1UhHazigFHjPYcSSAc+emmU+/EBXHqO65xcnpIS/jcxYpdOCWMXE+uvh8XtMhqKdR9EX1qvtY1/zJjArjVUy5hTV7PFEsaK+mINuSUxh0jiNinNR+r+Pf16krjW9UzPPHHLLQrQ3cudWZQii5/M+C4WSLKHMhDmKfenv64WrtyXrqn/mc5I1BQ7JkL7GCUZd2qobQ4GGfJ7RWkD4qUEM8bXXqkpAwyA97g16UDoT1dx82eQOrouIqBqSw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS0PR12MB7971.namprd12.prod.outlook.com (2603:10b6:8:14e::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 07:00:49 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 07:00:48 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 16:00:45 +0900
Message-Id: <DN97B0T16740.9FV6IKYVGVEP@nvidia.com>
Subject: Re: [PATCH v3 00/11] gpu: nova-core: gsp: preparatory patches for
 the r000 firmware
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>
References: <20261130-nova-r000-staging-v3-0-55aceca8e958@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v3-0-55aceca8e958@nvidia.com>
X-ClientProxiedBy: TYCP286CA0220.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c5::20) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS0PR12MB7971:EE_
X-MS-Office365-Filtering-Correlation-Id: c33398ff-eb87-4baf-2e84-08df4f78d40b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|10070799003|23010399003|22082099003|10067099003|56012099006|261022075727099003|261021121427099003|261102123227099003|11063799006|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: DZRcdq8Sog7Gh7L7YDv8GrVDyrb/frLtxAhvYPCv/lN7rqlzUOVNZgUGDNPioFQvm7v5ibv5MrArVTQ/zTO6hTMsc76SqTG7JXF0lji9c5wPyh1jrgUHoVIhaTGwNYKmO1kf3oAhn814HbGy1zbM0emXwEi2iC6kufNd85lpr26ri9JDZSlX0MVMDRme1ccNx07AC7WYPPvYYQ0m299VnNAAQsZ5nLp7M9eYoufMTB7PLk9w4FA4JX4XZCKvMlRgB8vw+n1fDJtnNaGhIK+GLcBx1elktUW/Nyy8TQWHaTRGsPw7IfTSBZCxmB6jh0+F8lLyZWw1vuEHaPR4t7DuOj2sciz+g47mueFLb+kXKJOUEKWpeNBNL4O3d4wpAlFZC5297jawMrk3lYaBnMvjUJJL/lTOlT52dS8UpQt3GjSFYdyycucZJ41UEEigKjO+uJ9T3OeirY9bLwiz662/U5m1cOrgYB2MMAxHA340dOHCyQidxEaoeBcpwziHR0Aqlcx+Ltl11JDxSEUhIm9O3ZFAKfrtPdo6ggun/M/qnueE5/EzCbaOb2WteU+wTDecnMPF4F/kSk5/8e3LmzZ79Fs6fV2h5c08l4+lPlJXZO5zLhYBJVuIe2X4jk20iSXAVktEaXU0F2Hrnwxt+7SmUjf6ZHE+gyLAUl4Kk/1g1BQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(10070799003)(23010399003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261102123227099003)(11063799006)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y0UwcDZ0NFVNbmFhVFE3NWFTS0RMaXhEc25sSkpMRWlacHBiNWJqb1ROY00r?=
 =?utf-8?B?eE5VZVlxRkx0TlRvNUFjemVZNFNqL1J5WFhKcTZvNkN5Y0ZwOGZ2MVZQM3NT?=
 =?utf-8?B?MDk2aTM2KzJmN3AwY3ZXcW5zWno4MXgya3lSdVBiZHFEMStFU3owRVNEN1dZ?=
 =?utf-8?B?OG10NXA2OGdLU2UwMTZ5M0pSYUc2aE9tb2dPQkxVRURSMzRtajZ5U2pBdm1O?=
 =?utf-8?B?OFhyY1BjOFZRVkwza21sV29HYWRqbjIyUWcwbjkrSHpaMTkyWU56bXUwZ3hP?=
 =?utf-8?B?K25WY1Rna0hnc2lFbG5Oa0xWNjM0cThBU1BvbzM4Rzk3TVBiK0pnWEdSNDcy?=
 =?utf-8?B?Q2tFWWhxTjhzUGhzaVVxSEJzUWpMdHhiOFNyT0Z3MDFGUWxWK2huU1dhb1h5?=
 =?utf-8?B?WitSQjBwQ1dwd243U3FOMVJVenRuV1JycjdQRVFRbFBzYjl4MzUydjdhWDc1?=
 =?utf-8?B?NWNZUC9FWDF0ZGNGSVJuWEtMNFQ2aEpJM0pjaCtSSGVJSXZuWGpYNmNFNW10?=
 =?utf-8?B?YkZERC9xY1hPSkw2RFBpOVpiSnl5VWtMbERKMnZ4aG41Tk92T3VCNmsxSWZC?=
 =?utf-8?B?a0VMR2R3U2NTQXc3WEl0NC9QNWZpZzVZSzkrR0VMOEpwWXdoSXNPOEU1TTlU?=
 =?utf-8?B?WFR4REdxQTRQcVFuUFM5MmV6cDNHbUhoV0dGSjNzYnl0Y1JwU0xsUHMwVy83?=
 =?utf-8?B?KzBQSGUyZ3hiQzcyS281Q3IyOGc3Qk1jdVBFWXZSMEhid2d2Uzdac1B2Um5N?=
 =?utf-8?B?Vll5dXhKOXR1clVuYXRlWG53WUZNOVo3dWVRT3B1K0N0YUpPMnh0WkZ0Vk9L?=
 =?utf-8?B?SCtyQldsb0JSalhsY2xRendLQUkya2cwN2lKNVFDUklka0QzS0svRXpLakdE?=
 =?utf-8?B?dDRxbjRnL3htUnFBZVVhOWFnSlV6TXUzcEJVKzhKTFBmQmJwS3k1VG5EL0NW?=
 =?utf-8?B?SEV6Qy9DQm56eHo1T0tJYUlFN3c0RjJhd3FvNDVUeDdKMlBxcTJnVFY4am9H?=
 =?utf-8?B?Yit4b2Y4U3NyZE1MVlZqNnFOTjlnazI4Q3ErMUFmc2lZcU9pbW56SzdUaW9s?=
 =?utf-8?B?NVNMNUJNQXpTeHVFOWR1MnFNZGRYSkJQTERXaHFITGZCS09qZ1pkQTBNMm9W?=
 =?utf-8?B?VEZjS1BuWmJFOVEwTDgvc0thdko2REROS1h6SVBUOGkwVWh2QUNIdUZLZTYw?=
 =?utf-8?B?UkJDL2J0QWVOOGFTekdvVno2S1pldlJDU1VRTGV1b3lYZEhsRFU2dW4zZE9J?=
 =?utf-8?B?eXhvY0NIN2J3c3RvQkNZMExjeHdqS25hSHN5V3p6SGdqcWUvZDhpRmY1ek1i?=
 =?utf-8?B?V3ZJTjJ4cUFtby9jcWVxem13a2pKaUlpeHlrcEdBZzJmSVJ1RXJ3UEI3ZW04?=
 =?utf-8?B?dUgwa0I2cmRIRldvdno3QUh3dnRWWmRmMmNOVThQek53blVYaFg1VTB5ZGxH?=
 =?utf-8?B?WWhNVlBVakl5VGcxUFM4N0ZRdEloL1ZRRFRHRy9ESkNYS2dMYTd2N1M0Y0xk?=
 =?utf-8?B?TU83ZGV6ZG5Wd1IrN0dEYjVNOU9BL0ZLUnd3dUFoNHVoTVBDZ2l1ZVkwaUZY?=
 =?utf-8?B?dTVJN2M2aUt0RlRRWmFPejRuT3h1bVJXTS9wbTZwekpubEV4WVZlUHpCTmFa?=
 =?utf-8?B?NEFQbjRlVHFQRHo0cFUxRGhJNE9MREZYRzMwYmhyMG5vQitZdnY3emJOWUtp?=
 =?utf-8?B?dStKVkZQV0tGY3NmNXZDbzlpM2NFbkdHKzlLOWZYR0gzZmtNVDZUUjVnT1J5?=
 =?utf-8?B?TFhYYXFjUXgzSVEyQkJnMXZTYWtRbHBjZldZUVoxb1hnZERXMzFzM0Jpakk4?=
 =?utf-8?B?emVrOUxoUUwrenFTSlQ3RGVWWXAyYWZ2OW41eDlQR09vWDdWcEhTenQ2Y0hE?=
 =?utf-8?B?ZFJLdjFURVF3bktSYnVYSm4zdk9TckhQdmVSM3IwMXVFZm0vU2VtRFU2cytW?=
 =?utf-8?B?emFWUERIZGpKYTJzRkt4R25WaFByRE5tUmUzL1NueHRtZ2RGK0xtWTVFUXh5?=
 =?utf-8?B?VDloMVhtb0xOMHBBZEdiM1J5VFh0aEF1ZnFkZVErWTgvS3BtMG9MbnpOb0ZE?=
 =?utf-8?B?QXJKNmhDY1lraytrTDZrR3BFOGswaFliWWxNbDY5ZDE0QkRPV21pMXNxQ3Mr?=
 =?utf-8?B?a1QwWEpDOGZ0OTZuVTlKRFg4MGJFWDM0Ykd6TnpXSUE5VC91QmcwSlViL0xC?=
 =?utf-8?B?TkJUN0FYWkcwRDJVemp3bGlCdTlBNjU3Mzk3TlEwcHg4NDh5TUdwNzRDYmFu?=
 =?utf-8?B?TzB1L0cza2RCZ0VQMlR3cEFZa3hkU3JwVnlLTksyenJ1WTlRd0hNZW1vZFh0?=
 =?utf-8?B?d09LNkF1UXYveEFkeXZzeWtSWFZ1RkttRkpTbmZRQjcwYUdUeGp1dUVRUUNl?=
 =?utf-8?Q?69lljuHW1fa+UDkKv7u3QXpRComMvQHMXLE9tnaqqS5/s?=
X-MS-Exchange-AntiSpam-MessageData-1: OiG4A8lHVOChUA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c33398ff-eb87-4baf-2e84-08df4f78d40b
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:00:48.5437 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yrJxkAHb34D/tELSTogb6buXtAKFPPSCsadpLY5ETGWB6D39dDh5p6zf9FsM7PSUu+mQk3zP60pCy9CSK28kcw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7971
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 5:42 PM JST, Alexandre Courbot wrote:
> Alexandre Courbot (2):
>       gpu: nova-core: gsp: cmdq: reduce visibility of gsp-level constants
>       gpu: nova-core: gsp: take all the msgq layout values from Cmdq in M=
sgqTxHeader::new()
>
> John Hubbard (9):
>       gpu: nova-core: gsp: rename and move the static configuration type
>       gpu: nova-core: gsp: return the static GPU configuration from boot
>       gpu: nova-core: gsp: add the short name and GID to the GSP_INIT rep=
ly
>       gpu: nova-core: gsp: compute the msgq entry offset in MsgqTxHeader:=
:new()

These 6 patches, pushed to drm-rust-next! Thanks, I'll respin the rest
with one additional patch that I forgot.
