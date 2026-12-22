Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC50F606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MfIZ+pb3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F36910EAF4;
	Tue, 22 Dec 2026 10:05:16 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D32CC10EAF4
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 10:05:09 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 30AE84E41A86;
 Tue, 22 Dec 2026 10:05:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 005F5602E5;
 Tue, 22 Dec 2026 10:05:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 866D5103C1A89; Tue, 22 Dec 2026 11:05:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797933907; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=1GgDf5AXFRF40YILK7+INMz4bg5OtUlhe3KJwr4ZUG4=;
 b=MfIZ+pb3EIS3WV1K63HkyNOUnivlpTIOVS8QwX9HSMSxw8A0DKoppZjiP4E/Jj4Us/HkN8
 lnv9zvdjiEUUO83cJcxlBtCM1VdlbO82muhnA3I5K8MDPMzFVFE0b/3gOUQBxe7jciU4l6
 lJ3tFp05ZyZ2BZ5xpSxwV6oWV453ktwxz95F0uGhMOsVrnF/5drMzJn2fmi54BbujVS4yo
 GVC0RW6Ejj+N/AgGn1AL7NULqXTil59XJvqCqP+HMm27GAI3gMb6RWPsHQtRCZDtms1LBI
 bMt+ru/xGErPwXppdXtY5kA85SgCWyogr6EPrJBjsDUMMR5UFFZmQ78SbP0xcQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 11:05:05 +0100
Message-Id: <DNR6DLQSAO6C.3BCZRA1PGPEUE@bootlin.com>
Subject: Re: [PATCH v4 24/32] drm/bridge: ti-sn65dsi86: implement
 .get_next_bridge
Cc: <dri-devel@lists.freedesktop.org>, <imx@lists.linux.dev>,
 <Frank.Li@kernel.org>
To: <sashiko-reviews@lists.linux.dev>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261125-drm-bridge-hotplug-v4-0-822722850492@bootlin.com>
 <20261125-drm-bridge-hotplug-v4-24-822722850492@bootlin.com>
 <sashiko-outbox-233960@kernel.org>
In-Reply-To: <sashiko-outbox-233960@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Nov 25, 2026 at 7:18 PM CET, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] drm/bridge: ti-sn65dsi86: UAF on pdata->next_bridge in
>   sn65dsi86_get_next_bridge()
> --
>
> commit 79f96bd174206efa5c1019cb2a4980bed689b63c
> Author: Luca Ceresoli <luca.ceresoli@bootlin.com>
>
> drm/bridge: ti-sn65dsi86: implement .get_next_bridge
>
> This commit implements the .get_next_bridge callback and sets
> DRM_BRIDGE_OP_GET_NEXT_BRIDGE to expose the downstream bridge in the
> ti-sn65dsi86 driver.
>
>> diff --git a/drivers/gpu/drm/bridge/ti-sn65dsi86.c b/drivers/gpu/drm/bri=
dge/ti-sn65dsi86.c
>> index 38318113a534f..6dadcd7eb8d18 100644
>> --- a/drivers/gpu/drm/bridge/ti-sn65dsi86.c
>> +++ b/drivers/gpu/drm/bridge/ti-sn65dsi86.c
>> @@ -743,6 +743,13 @@ static int ti_sn_attach_host(struct auxiliary_devic=
e *adev, struct ti_sn65dsi86
>>  	return devm_mipi_dsi_attach(&adev->dev, dsi);
>>  }
>>
>> +static struct drm_bridge *sn65dsi86_get_next_bridge(struct drm_bridge *=
bridge)
>> +{
>> +	struct ti_sn65dsi86 *pdata =3D bridge_to_ti_sn65dsi86(bridge);
>> +
>> +	return pdata->next_bridge ? drm_bridge_get(pdata->next_bridge) : ERR_P=
TR(-ENODEV);
>> +}
>
> [Severity: High]
> Can sn65dsi86_get_next_bridge() pass a dangling or ERR_PTR pointer to
> drm_bridge_get()?
>
> ti_sn_bridge_probe() obtains pdata->next_bridge with
> devm_drm_of_get_bridge(&adev->dev, np, 1, 0).  For a non-panel downstream
> bridge (such as a DisplayPort connector bridge), devm_drm_of_get_bridge()
> does not hold a reference to the returned bridge, so pdata->next_bridge
> becomes a dangling pointer if the downstream bridge is removed and freed.
>
> Even for a panel bridge, its devres release is bound to the child
> auxiliary device (&adev->dev), whereas pdata->bridge lives on the parent
> I2C device and neither ti_sn_bridge_remove() nor the probe error path
> clears pdata->next_bridge.  In addition, ti_sn_bridge_probe() stores the
> result of devm_drm_of_get_bridge() directly into pdata->next_bridge befor=
e
> checking IS_ERR(), so a failed re-probe leaves an ERR_PTR in
> pdata->next_bridge that passes the non-NULL check here and is dereference=
d
> by drm_bridge_get().

These are fixed by this other series:

https://lore.kernel.org/lkml/20261217-drm-panel_bridge-remove-devm_drm_of_g=
et_bridge-1-v1-23-ef065e26b301@bootlin.com/

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
