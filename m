Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7C2606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=E02uDNT/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7595510F268;
	Tue, 29 Dec 2026 14:41:07 +0000 (UTC)
Received: from OS0P286CU011.outbound.protection.outlook.com
 (mail-japanwestazon11010020.outbound.protection.outlook.com [52.101.228.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5FD510F268
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:41:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MfGCDG3WM+o65LnIs5UofUC3gsov5emVn1dp8CLv8bGD/J7ad1LUkbH8wtbJPEJEm0QG3HIRt5Qpk/cGHzEK9jUqcJZS7TtB0ozTPv5cXjDsHII3Ttw4WuJx9SKXyhuWVEp+042ltxXAKgflrUzHrFmnNwEtaeUdVwgoB/UaDAJL7CgCaa1XUYSeT2fM5NsRJnf9PL00jsnJAK8rC7O8lXfJHTZXJ+7FoccqaARiWcv1+/VyNlI79enCSLJK5V8XIlTR9bFqY6JJ9rJzFJJjQUDgGtDFp9z4Oenx3jIU9ydj8MnLZm+tiZ2fNmET4DrRsOmv6lpAsXZU33pl0Zhqyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H6+m/iowjUSmXwxpL5sM8phcRSbgcr2looCIChJq5k8=;
 b=Ffcz4UU7rUhYXI5nnyQcCqTI4ZWTHgBYqJiCK94L1+/Q4oIhqSBSCXPSIE2LDR3MM5uhWyG8jAap+X8KOkWcnN3hlLvu0T/c6SiSbERlUdwZnT7yMeWOui9GFV/RV6oHmoup9b+JwtEqQxzFMQlk95M1L7xCPSOTUsHHqbFTxMuW+30q2K+1s1hhk0lHY0c9YPryNY+PAU1RQ+/+AlTTFmwCBInEKuRALQHJ0PtqvsiM0iXmUKggoHiauDNyDMG+A6mSnyFPuQ4CA2HbCjcmeDxLMHPKuar1HZpb+/Bu2wdf/qatpW1dZGw74nNB7Y4lESZ9hoIhceB+aqCDS2F23g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H6+m/iowjUSmXwxpL5sM8phcRSbgcr2looCIChJq5k8=;
 b=E02uDNT/J5ys02XQFuPqC1e4Ti5pXmk+jtSIZEsSmj5vpkXjH6hrS7YwpqkkBcI14khiJtUxFlsA66nrrZwkY8vungw1xQm+Znu7lhuTHkP3jfD8BbgrSMf18sFU3JyvPHYy0srLFpcAC72EidMGuer1S1UjXOR97gIz8+IoMDo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by OS9PR01MB917598.jpnprd01.prod.outlook.com
 (2603:1096:604:517::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 14:40:57 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0779.007; Tue, 29 Dec 2026
 14:40:52 +0000
Date: Tue, 29 Dec 2026 15:40:36 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
Subject: Re: [PATCH v12 11/13] drm: renesas: rz-du: Support several DU
 instances in one DRM device
Message-ID: <azPGZNWTrq4bobWU@tom-desktop>
References: <cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
 <b49d7ced26c2fface55bd2da6c731d0f8ae883ea.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
 <sashiko-outbox-286078@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286078@kernel.org>
X-ClientProxiedBy: LO4P123CA0173.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18a::16) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|OS9PR01MB917598:EE_
X-MS-Office365-Filtering-Correlation-Id: 2af4b06d-b995-488c-32f1-08df65b9bd00
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|52116014|376014|1800799024|5023799004|11063799006|56012099006|4143699003|6133799003|3023799007|22082099003|18002099003|261021123027099003|261021121427099003|260925021311599003|260925021911599003|260925022911599003|261102123227099003|261028144727099003|261009223027099003|261022075727099003|261026121527099003|261026140227099003|261022105027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: VjT7qfOXH+uESdqfyX/RnxhSVnL8FktLS3cZs23FHEMN9hXNN6SuGarS6uhC3mWlK3WozOIJaFpzq58LZlHN27nj+gLCsa6NUSoaQpJPTTg71stBXxj7CgvFoKjXIsgUWLo8XvWRuskyJjkpPwwyNI4j/nA7GJQ0o75hrtLap9v+W5JNwz571PSKBVTrLyNACuS2lz/rTmDfp8uqrb6gJihFbGmPqOk4KLyZ89d4MudOq0Z6dDL0l2faqHyUO0Wx8uLGk0ANhip1RPUAhMwD/J0z1du9DzPSFoECe2PUFLEcnm2tmJa9N7hqeek8JOEMn3qSA0yRi3Ps6xT1JOrRO7gbaSUUw1RmVtAtyDkSVfckTrgGgskAaq/gUzrHCxh7HsUtppIQpqaTUCZnHuqQ26TXF+1QZdJFzfl65EFteLu22bEQtcTXLnykcfnU3po9VAZQZJsJ+dibEwWDELjXwvEf5DWOjw54j//ehG9kA77tt7BmeWa6NSlOVTjGwOxRg32wZSlign9MClHTitW9vwTO3pHH11VeuRi/iIgqYbYIXhbOMHnYaeau/Na2pthqJe4+qL0vaxV5RWIjCjwKjrSYn8kdfBY7+24d1jdOCKxfuE7RIvQ7/T0uYT5LE3Z5A/TtB4pUFI3b7JQY76me/hJR2UXnE2ooBYD0XGdgKsk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(52116014)(376014)(1800799024)(5023799004)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(260925021311599003)(260925021911599003)(260925022911599003)(261102123227099003)(261028144727099003)(261009223027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261022105027099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?ECFu4mSaUGEdAigo0axrJSuj/gDgjEHZmImr7KrfoX9wlUCqqRIEDPdO3p?=
 =?iso-8859-1?Q?urLWik7tPn1Dg74K6vXbOxZKVfWS+nzy0uly36U7gmcA9NhLjpQhlvgs8o?=
 =?iso-8859-1?Q?RJsgkOcf468dE1U43qHJVTKBwFXW+xWQ+H8GA8sn0fT7rGtRmXwKyAimmW?=
 =?iso-8859-1?Q?eo8IJ7ZIr4opnq93eC8EhrgIx9QOgALMQwqBhFs1zjJSuEWaug/WgqwhHW?=
 =?iso-8859-1?Q?uRghTO/O3FLtUre+jnu6h19iou012mTj2VfS2P9ZPkT3Raww0tlVVUwjyN?=
 =?iso-8859-1?Q?MAA3VjNDXvJ761oZ0CuHp7+ONt9YLgfOlodne7MZ2G0xMpdGA7qaoU3DrG?=
 =?iso-8859-1?Q?ogev45Qyfj9HwXsB7mjThAvN3qelatzVh/fuQlPQbYtClWfrIrcNMOzPiL?=
 =?iso-8859-1?Q?9uHkewRwstqhZogyGqJrPWX8uWeF7pIGCvy7e7p+uCq9/NcOSYMcobUKLZ?=
 =?iso-8859-1?Q?Me6kB337Db4AiBSrrqeuZRYue4i48qPoPasvM5mUc55nMY1k80O9Dyl0K2?=
 =?iso-8859-1?Q?T300Stdq0kQ7LQrjHCVuETZLQQx1KqzM0VDpObmkDENP/mSycSPVrtHyIo?=
 =?iso-8859-1?Q?Ecgi7OmDCFTYNic8A3jDKlxrRpePdENMwNphbQundH0Lv6J8D8lO/ymPMc?=
 =?iso-8859-1?Q?1l1OOHDkmlOZsnyPctpnSCqvXItjvs+x6ZpD8rvZpISgglezffEqDXpkQe?=
 =?iso-8859-1?Q?XkBEgm2a3cen74h1nsvV1Pb+S7dtt2lLwCc0A04cH6Rd1XuIc/y4iE5mAK?=
 =?iso-8859-1?Q?vyFYMgkIPMc8RzKEtvu76PNlSKSuV2cS1Iodf8yGDpQof7s6FHgE4y8RBk?=
 =?iso-8859-1?Q?bN/wB1458sMR99esU/hcr4DsFgAuCPU4wIa7oeTB+rKCzDWVVh5VWreO/l?=
 =?iso-8859-1?Q?yvrArhRdRs+8EQzw1zmXhMzccupDfKizkGVaWo3K1FyKp0bPk4Zfm1LTI/?=
 =?iso-8859-1?Q?NgtYhaULUcNpiowCEp1gzyR++fxOFtAE2jVuV0xQFwDE4glyGHROs3pPZn?=
 =?iso-8859-1?Q?OTx9svSh8iMhgVmeBTYb52aOhd9d/Ez51o8NaOxoxh2yrK4PCfc+dLGsMC?=
 =?iso-8859-1?Q?GW6wTCWoFKd1MwNTer5eYUcCiSsCn0jRBo9Nhll04f9Kd5t3eQ3L4INNEs?=
 =?iso-8859-1?Q?WnfB1lUHOTmqYDWgqUIZUGLYiPbRdg4fLkqrs7LY/IjORWwFVLW6gOYm5q?=
 =?iso-8859-1?Q?IOqiXNwN1eZJ/VhrgHlXiJNATAeBQQibb8+Ib+N+b5sbcJejgeXbO0gv5Z?=
 =?iso-8859-1?Q?8/DX21bB9hMWW91bByjECaOKG6z1u3RenX99T0AxNKzDNT2LkIF70iNb5k?=
 =?iso-8859-1?Q?dmK4s6AL4wJz6ZURx3nXC0eK1WHpaufGsUcuDOgtAHSlcDvpe+ze+B9QTk?=
 =?iso-8859-1?Q?9DabQBxw03Jo32SDxat0JMeiPzlq6rsO5R50XXsRv+dBHDLriiTp3udPzg?=
 =?iso-8859-1?Q?i/vBllgFRtptB3BM5adAnhVCy8DyAe52fmCkiKJJz3Tmf8XRBt5cEboaT+?=
 =?iso-8859-1?Q?2HM0r6iD+MfVN//YYldhWWcSWhDoWsvyBkKv6V+HjBfkYjzXDjWLPkCE47?=
 =?iso-8859-1?Q?QQLNZUTDcHsVYks0BXhan8/l86e2HwdtiCNEM2CJQBIhno9ucp4tIntLx3?=
 =?iso-8859-1?Q?qm2b/sBXndjAaodmeKwMM0vTrc/p2shG+zOMroPUMvLqwVdDqRRSxISH2d?=
 =?iso-8859-1?Q?QXTzHRP4NFf8NqnYy/ILcVuPpQlZtDFS1czA5Q7Yonu3eUvwpgDHgGNkvg?=
 =?iso-8859-1?Q?eYGFhjWTn7DnlSmA5AznQTzdFUOHpxjgS7Y6sP8pRujTgrxrIyo9t2vq3d?=
 =?iso-8859-1?Q?lYuuyUrOuMvHioVg/qBeVC907PfpJW0Eiq0PYq4nXIGEj72h8TAC?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2af4b06d-b995-488c-32f1-08df65b9bd00
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 14:40:52.5985 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i7ZchOZRB0Z+oJwYbTzlCU00S+D5/Fs4RCiiJFbe2lpVb/5N+u1dKFoiLiiYMBHsxO9Eh7qFnBBzi6fNDqxnxz5W+c7chGtdjriu4y/WbdSgwnNmfU//Fnan2wKfmzdJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB917598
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, Dec 23, 2026 at 12:23:28PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] drm: renesas: rz-du: UAF via open DRM fds after unbind in
>   rzg2l_du_drm_fini()
> - [Medium] drm/renesas/rz-du: UAF via live DT role check in
>   rzg2l_du_instance_remove()
> - [Medium] drm: renesas: rz-du: UAF racing rzg2l_du_shutdown() with
>   component DU unbind
> - [Low] drm/renesas/rz-du: overbroad possible_clones across disjoint
>   CRTCs
> --
> 
> commit 213b6892033da1a6140d2dbf8d2b98997f71bf6b
> Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> 
> drm: renesas: rz-du: Support several DU instances in one DRM device
> 
> This commit adds an RZG2L_DU_FEATURE_COMPONENT flag so multiple DU
> instances can share a single DRM device via the component framework,
> with the first available DU instance acting as the master.  It also
> assigns each instance a CRTC index offset and links VSP devices to the
> DRM device.
> 
> > diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
> > index 1cc1fc9d0bec3..68f30aaf2f35a 100644
> > --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
> > +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
> 
> [ ... ]
> 
> > @@ -178,9 +182,28 @@ static int rzg2l_du_instance_init(struct device *dev, struct drm_device *ddev)
> >  	if (IS_ERR(rcdu->mmio))
> >  		return PTR_ERR(rcdu->mmio);
> >  
> > -	return rzg2l_du_modeset_init_du(rcdu);
> > +	rcdu->index = ddev->mode_config.num_crtc;
> 
> [Severity: Low]
> Now that multiple DU instances can share one DRM device with distinct CRTC
> indices, should rzg2l_du_modeset_init_finish() still set
> encoder->possible_clones to all encoders?

Already discussed in v11, please check [7].

> 
> drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c:rzg2l_du_modeset_init_finish() {
>     ...
> 	encoder->possible_crtcs |= route->possible_outputs << rcdu->index;
> 	encoder->possible_clones = (1 << num_encoders) - 1;
>     ...
> }
> 
> When two DU instances expose instance-exclusive outputs on disjoint CRTCs,
> this advertises them as mutually cloneable via DRM_IOCTL_MODE_GETENCODER
> even though no CRTC can drive both.  Restricting possible_clones to
> encoders with overlapping possible_crtcs would match the drm_encoder
> contract.

Already discussed in v11, please check [7].

> 
> [ ... ]
> 
> > @@ -243,13 +274,106 @@ static int rzg2l_du_drm_init(struct device *dev)
> >  	return ret;
> >  }
> >  
> > -static void rzg2l_du_drm_fini(struct device *dev)
> > +static void rzg2l_du_drm_fini(struct device *dev, bool has_components)
> >  {
> >  	struct drm_device *ddev = dev_get_drvdata(dev);
> >  
> >  	drm_dev_unregister(ddev);
> >  	drm_atomic_helper_shutdown(ddev);
> >  	drm_kms_helper_poll_fini(ddev);
> > +
> > +	if (has_components)
> > +		component_unbind_all(dev, ddev);
> 
> [Severity: High]
> Can unbinding a DU instance while userspace holds /dev/dri/cardX open
> cause a use-after-free on component clocks, reset controls, and MMIO?

The component part is new, but this already exists with a single DU.
The current rzg2l_du_remove() [1] does:

	drm_dev_unregister(ddev);
	drm_atomic_helper_shutdown(ddev);

	drm_kms_helper_poll_fini(ddev);

and the DU MMIO, clocks and reset control, are devm managed and are
released right after rzg2l_du_remove() returns,
even if userspace still holds the DRM device open.

With these changes the resources of the componente du are released by
component_unbind_all() (instead of  devres_release_all()) but stilll
after the same three calls.

The same pattern is used by: [2], [3], [4], [5] [6].
I'll prefer to keep aligned with these drivers.

> 
> rzg2l_du_drm_fini() calls drm_dev_unregister() rather than
> drm_dev_unplug(), so open DRM file descriptors can still submit
> modesetting ioctls after component_unbind_all() releases the component
> devres resources.
> 
> Without drm_dev_unplug() and drm_dev_enter()/drm_dev_exit() guards in the
> CRTC callbacks, a subsequent atomic commit or close-time teardown enters
> rzg2l_du_crtc_get() and dereferences freed clocks and reset controls or
> writes unmapped rcdu->mmio.
> 
> > +
> > +	dev_set_drvdata(dev, NULL);
> > +}
> > +
> > +/* -----------------------------------------------------------------------------
> > + * Component master
> > + */
> > +
> > +static int rzg2l_du_master_bind(struct device *dev)
> > +{
> > +	return rzg2l_du_drm_init(dev, true);
> > +}
> > +
> > +static void rzg2l_du_master_unbind(struct device *dev)
> > +{
> > +	rzg2l_du_drm_fini(dev, true);
> > +}
> 
> [Severity: Medium]
> Can unbinding a component DU race with rzg2l_du_shutdown() on the master
> device and free ddev while drm_atomic_helper_shutdown() is using it?
> 
> device_shutdown() holds device_lock(master_dev) when calling
> rzg2l_du_shutdown(), which reads platform_get_drvdata(pdev) without
> holding component_mutex or taking a drm_dev_get() reference.  Unbinding a
> component DU holds only device_lock(comp_dev) and component_mutex:
> 
> CPU0                              CPU1
> device_shutdown(master)
>   device_lock(master)
>   rzg2l_du_shutdown(master)
>     ddev = platform_get_drvdata()
>                                   rzg2l_du_remove(comp)
>                                     component_del(comp)
>                                       take_down_aggregate_device()
>                                         rzg2l_du_master_unbind(master)
>                                           rzg2l_du_drm_fini(master)
>                                         devres_release_group(master)
>                                           drm_dev_put(ddev)
>                                             kfree(rzgdrm)
>     drm_atomic_helper_shutdown(ddev)  <-- use-after-free
> 
> Because rzg2l_du_master_unbind() cannot acquire device_lock(master) under
> component_mutex without an ABBA deadlock against removing the master
> device, a dedicated lock protecting master drvdata and teardown/shutdown
> (or pinning ddev under it) is needed.
> 
> [ ... ]

Already discussed in v11, please check [7].

> 
> > +static void rzg2l_du_instance_remove(struct device *dev)
> > +{
> > +	const struct rzg2l_du_device_info *info = of_device_get_match_data(dev);
> > +
> > +	if (info->features & RZG2L_DU_FEATURE_COMPONENT) {
> > +		if (!rzg2l_du_is_master(dev, NULL)) {
> > +			component_del(dev, &rzg2l_du_instance_ops);
> > +			return;
> > +		}
> > +
> > +		component_master_del(dev, &rzg2l_du_master_ops);
> > +	}
> > +
> > +	if (dev_get_drvdata(dev))
> > +		rzg2l_du_drm_fini(dev, false);
> >  }
> 
> [Severity: Medium]
> Does re-evaluating rzg2l_du_is_master() at remove time take the wrong
> teardown path if DT node availability changes under CONFIG_OF_DYNAMIC?
> 
> When a DT overlay is reverted, __of_changeset_revert() marks the master
> DU node disabled or detached before of_platform_notify() invokes
> rzg2l_du_remove().  for_each_available_child_of_node_scoped() then skips
> dev->of_node, so rzg2l_du_is_master() returns false for the master.
> 
> Taking the component branch hits WARN_ON(!component) in component_del()
> and returns early without calling component_master_del() or
> rzg2l_du_drm_fini(), leaving the DRM device registered and
> aggregate_device referencing a freed component_match after devres cleanup.
> 
> Conversely, removing a remaining component DU after the master node is
> disabled makes rzg2l_du_is_master() return true, skipping component_del()
> and leaking the component entry on component_list with a dangling dev
> pointer.  Recording the role registered at probe time avoids this.
> 

Already discussed in v11, please check [7].


[1] https://elixir.bootlin.com/linux/v7.4/source/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c#L152
[2] https://elixir.bootlin.com/linux/v7.4/source/drivers/gpu/drm/renesas/rcar-du/rcar_du_drv.c#L667
[3] https://elixir.bootlin.com/linux/v7.4/source/drivers/gpu/drm/rockchip/rockchip_drm_drv.c#L220
[4] https://elixir.bootlin.com/linux/v7.4/source/drivers/gpu/drm/sun4i/sun4i_drv.c#L139
[5] https://elixir.bootlin.com/linux/v7.4/source/drivers/gpu/drm/imx/ipuv3/imx-drm-core.c#L283
[6] https://elixir.bootlin.com/linux/v7.4/source/drivers/gpu/drm/exynos/exynos_drm_drv.c#L313
[7] https://lore.kernel.org/all/ayV72A5RisPGVxFF@tom-desktop/

Kind regards,
Tommaso


> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com?part=11
> 
