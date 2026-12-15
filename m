Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A2E606A32E
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 03:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=caytgwst
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9977810E0CF;
	Tue, 15 Dec 2026 03:37:35 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010047.outbound.protection.outlook.com [52.101.56.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8C3A10E0CF
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 03:37:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fw5oehExARXpcKuA8ZBAwSK2V+Zgiidx6FeqpLeIz0zV/qbrZz4PqCY9UnwU12fD+zt4yh0xF77j+vF92C8yY3FrhO2a2n62db/wPpE/wh5a4aViTeSO0RtOzzryKMhcs2BScueDPTjjpTb3FarqVVF9WfJF2VEkGtaeZfNbC9j4VlY+NkrXwxkcvC2/6TayEwxsgggirv6gEEkeXm65JB+qIo8LZj8O2x0D0lEEJsVypF9ZRp7SOew5er2vyoEWRmDUfhv4BwtaS09td+50qOTgbI9QLAPyURHv2+a8brnF68v1GRYnXnEYakrldUjHfHor2ocPUcdStS/iQbVc4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CF199UWLW4HiMyOvG9GylzX8fLf/v+hUu8la6jAgORE=;
 b=SNPWz1TcKUXVV3agd0mP1PWzPSaLSHFIQzh8D7rAmBsotwuBGMLFMktAsJrkaQAUr59gfTbr01O4WD9vUNVVig2Dbr7CnG1AXJqpHGOTYGBeLBOOTSNAX6FCiKS+Tz1LF+yTXDQP5i4nKhrG1YwjC1+mEhwhICQFFsi4vQX5Rbcjpxo93z+DtRKkTMmO1T2ndkPtwPWP0PT8G6//ONGSKcKersZJXAwMkE0anrgUZxhU7EFy0PhZJGt9CbLAbFoMXfHISOvthFOVy8zdBq7RjNBMRoklguzj/szXX1uHXUgUFYhTu/Wjw76r90hGYFn4NWtoY65FV45kNdNbRFExfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CF199UWLW4HiMyOvG9GylzX8fLf/v+hUu8la6jAgORE=;
 b=caytgwstBZfcAbUL4DKxkr13Yf3eZ9xT/dJiA+17fJPZHV4Yp3ovLxjj9YZFsYXuDzOVZNguY/FgbW+jjElYNZVEt3MxxPtABl/7/d7xZP+AIb2fJUlNgll7b3JuTpJ5LCFq0NAb9qApoNiT66yH8WomMOHM+DBc7ifFNn+CBr/z9/HHGvP3HhOWFtbxVH7jZ4JlM3smTmEiBvSDmbkDZhnAw0iw0yFMxMjqIP2aXBkL8K3M/UP7Nw3konHrCgl0UXNt6BBsYm7Fv1TyG6yLkQpyae7Ga7qOlaIKFGPCaO6UcLLkG3GJyJ8hQhWsqfRABoRlUswjYxixGgMNA2yIiA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DSVPR12MB664020.namprd12.prod.outlook.com (2603:10b6:8:3e5::8)
 by DM6PR12MB4481.namprd12.prod.outlook.com (2603:10b6:5:2af::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 03:37:24 +0000
Received: from DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf]) by DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf%4]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 03:37:24 +0000
Date: Mon, 14 Dec 2026 21:37:20 -0600
From: Daniel Dadap <ddadap@nvidia.com>
To: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 linux-fbdev@vger.kernel.org, linux-acpi <linux-acpi@vger.kernel.org>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>
Subject: Re: Plan to fix nvidia_wmi_ec backlight issues, help wanted
Message-ID: <ayC18NTQCum0zguE@ddadap-lakeline.nvidia.com>
References: <f10c039b-e9ef-4aae-8291-8f1e71074586@oss.qualcomm.com>
 <afoR5jUHLPXpYJ8a@ddadap-lakeline.nvidia.com>
 <e97fd630-d745-40bb-aa0f-bc28484bcf3d@oss.qualcomm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e97fd630-d745-40bb-aa0f-bc28484bcf3d@oss.qualcomm.com>
X-ClientProxiedBy: SJ0PR05CA0052.namprd05.prod.outlook.com
 (2603:10b6:a03:33f::27) To DSVPR12MB664020.namprd12.prod.outlook.com
 (2603:10b6:8:3e5::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSVPR12MB664020:EE_|DM6PR12MB4481:EE_
X-MS-Office365-Filtering-Correlation-Id: 51354c7a-d79c-4840-aece-08df5a5cbb9a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|10067099003|261026140227099003|261026121527099003|261021135927099003|261022105027099003|261022075727099003|261021130227099003|261028144727099003|261022113327099003|261021123027099003|261026130827099003|261022115727099003|261021121427099003|261102130727099003|261102123227099003|261009223027099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: OZVllFs+o94WMl5n97jUfQpXu2HktyCZjiC5c2pcLydUMOhUMYJUQRCiqHuGyfdG5KfQA+G0j5a/woXSdUVW8eD4NE1g0WqSZcjEJ8dCcEWkpKyJ0bGJSKG1jRhlaSTl4sIRjUgCkfwGHhsN2jaPFf0CDNgp0AiHf6Fao4CqM8mduTKeThVqgC6/Coud86R1RG09cH5uCcWyhILa+GNX2N98vgPgYOhG2/JFoiGSscvcsL4unFUjLWyXuIIsKVu1oEZ2wxe5m3cf7/vCeSmYulXWOTNET2pFlIuLVBi15DV1WY7yDvZm0vNuBXu3l4Wa30TwuDLiqAWxg/kpAmMcFzzJ32AP7kKd0EP+rJ/kWs7s+OxG5yFdKLochFY6MpEDaCAC3mRBs7Rzqfr6IPCIr5WIkHvPEy3BHpYl0DcJnGj+xTarEhAkr0hXoyd9xLeNJd5DGuwegtrvwjoBvFXXTSNIjRMGncXqKK7GUSMSDnBkSvt14u3BdKos3mqFqHAbZhKODjpWtzLjvpwaAjti33kG596KhtFaWYUayi7eID0gPu3nq7a1B3hLFd1fLH9fYOpEOsHf8hQGDYddHD1T5kZdGqowDPMq1HZtx0/F92euHEI2sLZk3gJzogtdZi4E4beU2NgRgCyp7aXHnrOK+4x3Pr5RTAqEeLj66YFYr8A=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DSVPR12MB664020.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261026121527099003)(261021135927099003)(261022105027099003)(261022075727099003)(261021130227099003)(261028144727099003)(261022113327099003)(261021123027099003)(261026130827099003)(261022115727099003)(261021121427099003)(261102130727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+Te15KRv+3EobAiEeZYYQlx/pYBOtxsb288QqIr4Jz9FR6WH5v/d0MxYZ0xD?=
 =?us-ascii?Q?1zB/jhQtwEY2g8S6C8ujqcuR2QQ4NDCGEnA67blXXHUADf77ilMTO2kcf5pb?=
 =?us-ascii?Q?rgQ8Gdwpj3dZTJxpslIjs/P0AhfomaXg53DVmdGQcN8zoTaWmPjHFVG++VqZ?=
 =?us-ascii?Q?XOyxbycj7bxmgmoxN8di7V6yOY2TUwcDmEmkg1jREtjL2tXFiqomEuhLGkz8?=
 =?us-ascii?Q?8sJn/CIZ0+ln7gtbqed/5nGnN43tQOUBoxiAu8Hon3y/lxjXecmiPiVYvveh?=
 =?us-ascii?Q?DT/uEOzAa7zOHzSzw7As7HYF5TGI9myg4neX9viLhej1TDuN6jjW83ZrrW3V?=
 =?us-ascii?Q?cSU+U/RkpbYmwQPSj1EBeyBDAzW80uF9fw853vZHZK9dBvdJ1g8QpNdgLjGG?=
 =?us-ascii?Q?HJJBvzSM1EoQTvMP+adUyfVKch2pFuCN54CbkWzvMSz+Eqo1xKFLZMtus3sG?=
 =?us-ascii?Q?6FC3BoP0gPra+tMsZPyDgTs7AuPJsnXUx4binUS50ylNPKXCStVAM/2b+FZk?=
 =?us-ascii?Q?el4bR0a5fjUTyUrGRgEa3CnmI18BV3a90VI46NauLYNiZ2mgsEIZeF/mBs5Q?=
 =?us-ascii?Q?5+kEqIXXvZtcOidHvG6mUZl8CZL2B9GpWpIkgmGG/S3RDsL4ymh5AHkrTZuQ?=
 =?us-ascii?Q?w5uiEvYDsw9y+5ICT+FOnESOTecKokJmoxxeQehTWqgD8OvCeIpDIeV84FXS?=
 =?us-ascii?Q?6bhbqYUherENAlzNfLsuiuR6gkDVXO0JqhoBkaLmScdY9x5/QsqCF4HO9vOG?=
 =?us-ascii?Q?3bR2kXFV4Tbp+MC/zrKZUE9ugGqMl69vdv9DUeWOCsmJOiYgvwqfTNUNgNg9?=
 =?us-ascii?Q?u4DOSMzeMq1eKEi//1KgN++wqRwdunhnyjZM5tiq07AE6CsvfxASZek+PZzB?=
 =?us-ascii?Q?vhNDbO7hGA2l8cj7TeHNH//Bevp0H/vlGiZVwDst7avWyCuTqq5Ginin0PtL?=
 =?us-ascii?Q?IY6pnqMShg/cpnWWZoIgPx6bP5bFUR2O/tI1Je4x3vs42E39irDVIsSkQUIy?=
 =?us-ascii?Q?sOMTD9a6Dz6oZmgB5the2qqeeSjWd91NMrHEHbaiVTy74Kad1GjbQCJPbVGR?=
 =?us-ascii?Q?C9POFwFsk3HvSbKPARzhYz/Gfvs+kp3Fq3caR8RSedxKC+DrQAyCpzNKgC6R?=
 =?us-ascii?Q?9NlOuT+XtUqZANGROYq5QcLY1jeY/Olyfah0yjhLFZfnHT2/JUDbhoAHROqZ?=
 =?us-ascii?Q?PRFzHsEdIYBt3DIGxmbolPypfuePJNCweDic5mRrlsNTZsHsyoXdxQhmQVSg?=
 =?us-ascii?Q?CzRws/Chm+Iuj1+a++MuhJ2dZKibRCVTZlEPPGTJA1+PmJ2wpEyXXvu3s/6U?=
 =?us-ascii?Q?rVCU7OKQRbaQ1VXh9iJiKVA6YPmD/rgHoFGlfJq7YzQsgkyV0R+6ecPOg3/I?=
 =?us-ascii?Q?nPi/v2vHs7PL6DCjbI2fL6ZNfN6wh3DCmgZRKXvBXw7NOtWyhRYX/3vLafhI?=
 =?us-ascii?Q?qifaV9I/2ferr+1YeoooB+q5k4A32bxTl6VICbyr6BKF+p5A7BVcyQBzuAAF?=
 =?us-ascii?Q?KF0FlWWNQAqX82LNv0QzNtnVUszOVypz7B9iFQaFCuieFnWofeBJcHGpgmXB?=
 =?us-ascii?Q?7Rm2ATyRm5wVaSBKHOsfElSmK5Ni0eZigj70Cdiw6evNuo9x9L+0fW84FClH?=
 =?us-ascii?Q?dFIzcioSwpC1z6PHDtMbuZIzr6W4RWIUjkY6MhkNjS9YiFyh/WWJVpGViOJJ?=
 =?us-ascii?Q?YpWUX8XFCuHr+Y+y5mRa6J1BW+RmjftjseFgwb8eDEzzH8y19boNi2WGCfPB?=
 =?us-ascii?Q?0h/1zLhCzQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51354c7a-d79c-4840-aece-08df5a5cbb9a
X-MS-Exchange-CrossTenant-AuthSource: DSVPR12MB664020.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:37:24.1637 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5C4e4QN/Q24NLTbphD4cWJHrSVFpNYaf5GUnPGs2TFqvB0c1vf4Wxh/07n43vluwZZWUSnj6dEKVLCN80vCibg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4481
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 12:09:09PM +0100, Hans de Goede wrote:
> Hi,
> 
> On 5-May-26 17:51, Daniel Dadap wrote:
> > Thanks, Hans -
> 
> You're welcome and sorry for this late reply brought to you by the better
> late then never department.

I'm never one to complain about a late reply, being a habitually late
replyer myself. :)

> 
> > On Tue, May 05, 2026 at 11:52:55AM +0200, Hans de Goede wrote:
> >> <resend adding pdx86 list, sorry>
> >>
> >> Hi All,
> >>
> >> A while ago Nvidia introduced a new Nvidia specific firmware method
> >> for controlling the backlight on laptops with runtime switchable
> >> Nvidia hybrid graphics.
> >>
> >> This is supported through the nvidia-wmi-ec-backlight driver, but has
> >> never worked 100%.
> >>
> >> The new WMI firmware interface has a method to ask the firmware if
> >> the backlight is controlled though the EC and this the new WMI interface
> >> should be used; or if it is directly controlled by the GPU and the GPU
> >> driver's native backlight support should be used.
> >>
> >> There are several bugs in the implementation of this on various laptops:
> >>
> >> 1. The method to get the backlight control source sometimes does not
> >> report the correct value.
> >>
> >> 2. On some laptop models which method (native-gpu vs nvidia-wmi) works
> >> changes at runtime, e.g. when plugging in a charger.
> >>
> >> Known affected laptop models/bug reports about this:
> >> - Acer Predator PH315-55: needs acpi_backlight=native
> >> - Dell G15 5515 with RTX 3050: *needs* acpi_backlight=native
> >> - Dell G15 5515 with RTX 3060: *breaks* with acpi_backlight=native
> >> - Lenovo Legion Slim 7 2021
> >> - https://bugzilla.kernel.org/show_bug.cgi?id=217026
> >> - https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/work_items/784
> >> - https://gitlab.freedesktop.org/drm/amd/-/issues/4512
> >> - https://bugzilla.suse.com/show_bug.cgi?id=1217750
> > 
> > I believe there were also a couple of cases where different builds of the
> > same notebook (as far as DMI quirks tables could detect) would be driven
> > by different methods, exacerbating problem (1) because adding a quirtk to
> > fix one notebook would break other versions of the "same" notebook. (Oh,
> > maybe that's the two G15 5515 bugs linked above.)
> 
> Correct, and that is indeed the 2 G15 5515 bugs IIRC.
> 
> > 
> >>
> >> It turns out that under Windows both a WMI backlight driver and a GPU
> >> native backlight driver get installed and Windows simply always calls
> >> both when the backlight changes working around these kind of firmware
> >> bugs.
> >>
> > 
> > Yes, it's frustrating that so many notebooks have implementations of this
> > interface that have bugs that get masked by Windows always using both of
> > the interfaces. I wonder whether Windows behaves this way because bugs of
> > this type are so prevalent, or if the bugs are prevalent because Windows
> > always behaved that way so nobody noticed.
> 
> See Armin's reply.
> 
> >> When this first came up, about 2 years ago, I came up with the below
> >> plan to fix this. Nvidia was supposed to work in implementing this,
> >> but so far an implementation of this plan has not happened.
> >>
> >> Note I do not have time to work on this myself. I'm posting this here
> >> in the hope that either Nvidia will pick this up after all; or that
> >> someone else can make this happen.
> >>
> >> I'm more then happy to help answering any questions which may come up
> >> while implementing this; and to review the resulting patches.
> >>
> > 
> > Sorry about that - I totally forgot about this proposal. I'm still happy
> > to help here, although if someone else is especially eager to implement
> > these changes, I'm also happy to answer questions, test, review, and help
> > in other ways as bandwidth allows. I have some clarifying questions about
> > the plan - it's been some time since we talked about this, so I apologize
> > if I've already asked these questions and you've already answered them.
> 
> As mentioned in your patch with special handling for some Asus laptops
> for this. I still believe we should do this instead (see e.g. the Dell
> G15 5515 case) and this should also fix the Asus case in a more generic
> way.
> 
> So if you can make time to implement this that would be great.
> 

I'll give it a crack soon. I agree that having a couple of bugs that this
could have helped with come in short succession of each other is a good
reminder that this is needed. (I'm still not totally sure that the CBL1
thing would be resolved by having a backlight aggregate mechanism alone.)

> 
> 
> >  
> >>
> >> The plan
> >> ========
> >>
> >> 1. Modify the core backlight code to allow registering a backlight-device
> >> for in kernel use only, disabling the registering of a class device under
> >> /sys/class/backlight .
> >>
> >> 2. Add a new backlight-aggregate.c backlight driver, which exports a
> >> devm_backlight_aggregate_register_or_add() function. Drivers can call
> >> this passing in an existing backlight-device (with its sysfs interface
> >> disabled). This either creates a singleton /sys/class/backlight/aggregate
> >> device, or adds the passed in backlight to the existing singleton instance
> >> if it already exists.
> >>
> >> This new driver always exposes a range of 0-255 to userspace. This acts
> >> as a proxie for any backlight-devices registered to be part of
> >> the aggregate, forwarding any brightness set calls to all backlights,
> >> scaled to their actual range. For reads this will report the last set
> >> brightness value (starting with the value of the first registered
> >> backlight-device).
> >>
> >> 3. Add a new nvidia_wmi_ec_and_native type to drivers/acpi/video_detect.c
> >> for both DMI quirks and commandline handling.
> >>
> > 
> > So by default both the native and GPU drivers would register a "normal"
> > backlight handler, and if the "both" quirk is set (or if requested via
> > kernel command line) they'll register with the aggregate device?
> 
> Yes.
> 
> > Would it make sense to make this more generic, with a parameter which
> > can be set via command line or quirks for which backlight devices to
> > aggregate? And then maybe instead of a new "nvidia_wmi_ec_and_native"
> > backlight type in video_detect.c, it could be called "aggregate" or
> > something else along those lines, used in combination with the list of
> > backlight types to aggregate.
> 
> Maybe, I think for now just nvidia_wmi_ec_and_native should be fine,
> code wise the aggregrate device I have in mind should already be
> generic.
> 
> The problem is how to make the glue code generic and I don't immediately
> see a nice way to do this. If you want to take a shot at making this
> more generic I certainly won't stop you though.
> 
> But if that turns out to be complicated I think we can just go with
> nvidia_wmi_ec_and_native for now.

Okay. I'll still go into this targeting a generic framework, but if Rube
Goldberg sneaks in and takes the place of my rubber duck I'll fall back to
special casing "nvidia_wmi_ec_and_native" as a preapproved special case.

> 
> 
> > Have we seen systems where both the iGPU and dGPU register their own
> > native handlers?
> 
> Yes this is quite normal on hybrid GPU systems. Desktop environments,
> e.g. GNOME even have special handling to detect which GPU is active
> in this case. Native backlight devices use the internal panel
> drm-connector as parent (IIRC) and GNOME picks the first native
> backlight where the parent's drm-connector "status" sysfs property
> reports "connected". This only works for static dGPU / iGPU selection
> but under Linux that is the norm.
> 
> > I vaguely recall seeing such a system, but I do not
> > keep careful notes about this sort of thing, so I'm not certain. If
> > there are indeed such systems, then "native" might not be specific
> > enough, and it may be necessary to explicitly name backlight drivers
> > individually in order to aggregate them.
> 
> The idea would be to aggregate nvidia-wmi-ec + both native backlight
> drivers into a single entity.
> 
> This is also necessary for the case where it seems that which GPU
> is driving the display automatically switches when going from AC
> <-> battery. Desktop environments seem to survive this by seeing
> unplug of one eDP panel and plug-in of the other. Doing (reverse)
> prime for sending rendered buffers to the GPU which now has
> the panel, while keeping rendering on the GPU it was already on.
> 
> That is there was this one laptop which needed nvidia-wmi-ec when
> on AC and native when on battery which I interpret as which GPU
> drives the eDP panel automatically switching.
> 

I think I've seen a notebook like that. I don't think it does actually
switch the eDP mux purely based on whether AC is connected (except at
boot time, I have seen them set the initially muxed GPU based on whether
AC was connected when booting), but it does switch the backlight source,
maybe as preparation for mux switching. I don't think desktop compositors
are sophisticated enough yet to fully handle a display mux switch and then
recover gracefully from it on their own, but it's been some time since I
have tested this. Many (maybe most? or even all, for the latest hardware
generation?) of the dynamic muxing platforms don't even issue HPD pulses
when switching the internal panel, so I don't know how the desktop would
even know that it needs to react to a mux switch.

> (I cannot find the exact bug report I'm afraid).
> 
> Either way I believe we've seen all cases of needing either
> the iGPU and/or the dGPU the native driver even though
> the nvidia-wmi-ec detection says it should be used, so I belive
> we should just aggregate all 3.

Yes, easier to do that I suppose. If we run into issues where somehow
multiple devices all have functioning backlight control and they fight
with each other, we could always add a mechanism to mask certain devices
later on.

> 
> > 
> >>
> >> 4. Modify acpi_video_backlight_use_native() to also return true if
> >> the __acpi_video_get_backlight_type() call there returns the new
> >> acpi_backlight_nvidia_wmi_ec_and_native.
> > 
> >> 5. Add a new devm_backlight_device_register_native() helper which
> >> calls __acpi_video_get_backlight_type(true, NULL) and if that returns
> >> the new nvidia_wmi_ec_and_native type then registers the passed in
> >> backlight with the flag to not register a sysfs class interface and
> >> then on success calls the new devm_backlight_aggregate_register_or_add()
> >> with the just registered backlight device; and if the returned type
> >> instead is acpi_backlight_native register the passed in backlight
> >> normally through devm_backlight_device_register()
> >>
> >> 5. Modify the i915 and amdgpu drivers to use the new
> >> devm_backlight_device_register_native() helper. Since this new helper
> >> checks the backlight-type itself, drop acpi_video_backlight_use_native()
> >> checks *if* the registration is the only thing guarded by that check.
> >>
> >> 6. drivers/platform/x86/nvidia-wmi-ec-backlight.c to not return
> >> early from probe when acpi_video_get_backlight_type() returns
> >> the new nvidia_wmi_ec_and_native type and for that type make it
> >> registers its backlight with the flag to not register a sysfs class
> >> interface and then on success calls the new
> >> devm_backlight_aggregate_register_or_add().
> >>
> > 
> > There still isn't anything tying a particular sysfs backlight interface
> > node to a specific display panel, right?
> 
> There is in the form of the parent (for native backlights) see
> how GNOME deals with having 2 native backlight providers on older
> hybrid-gfx setups. There is no such thing for other backlight providers
> though.
> 
> > Is there a plan to eventually
> > support this? How would this interact with that plan? I'm just a little
> > worried about designing ourselves into a corner that makes things harder
> > to untangle individual devices later if the need arises.
> 
> Yes there is:
> 
> https://lore.kernel.org/dri-devel/20261119-superm1-backlight-property-v12-0-89d5217d3618@amd.com/
> 
> to add a property to control the backlight on the drm_connector object.
> 

Okay, nice.

> ATM this only deals with native backlight support, but the plan is to extend
> this to also support older backlight methods like the acpi_video and
> laptop vendor specific methods. See my reply to an older version:
> 
> https://lore.kernel.org/dri-devel/3566a1c5-c273-4928-9a07-56064c0936f0@oss.qualcomm.com/
> 
> Since we won't know if native backlight control will actually work in
> the nvida-wmi-ec case, the plan would be for the drm-connector
> property in this case to go through the aggregator backlight device
> instead of it directly controlling the native backlight, so in that case
> things should work fine as it is just another userspace API to get to
> the aggregator backlight device.

Okay, sounds good. I'll have to read through your proposal in more detail
later to fully understand how the non-GPU (and by extension non-DRM-KMS)
backlight handlers end up getting mapped to a DRM connector property, but
it's good enough for now to know that it's being thoroughly considered at
the design phase.

I will close with a caveat that I do not actually know with certainty that
Windows behaves in the way I've described. It's merely been my observation,
on systems of this type, that Windows behaves in a way that can be most
easily explained by routing backlight change requests to multiple drivers
somehow. I have intentionally avoided looking into the internals of this,
since I don't want to be contaminated with knowledge that can't then be
cleanly contributed to Linux. While working on this I will try to source
the assertion that Windows behaves in the hypothesized way with the results
of targeted experiments and inspection of public Windows APIs and/or system
state that can be inspected by the public, and include documentation of the
relevant findings along with the changes.

> 
> Regards,
> 
> Hans
> 
