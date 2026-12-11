Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF71606A339
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zBMygM7U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A8B3113453;
	Fri, 11 Dec 2026 14:35:26 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1064C1133C2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:35:01 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id BC6F74E4196D;
 Fri, 11 Dec 2026 14:34:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 775A960223;
 Fri, 11 Dec 2026 14:34:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D3BB111ED0A02; Fri, 11 Dec 2026 15:34:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796999694; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=GGzEj2p3YQPdhRXMjEfIFczh2ZLzdt/oluhOe4rQ8sw=;
 b=zBMygM7U/lXkKf0fd/0eZuLH3emFjgcU2Mv5G/6vfArujo546YwGp+j59gY/20ewKZ4ebI
 QJloMiAxdRvU7u2WZ6rV9saMUZLEfv34YJ8iFrsaS2nVE+yDXPnwJixpNkUwdQCK7X1pxf
 2xbakjL1Qwz72ERBzk0nYN9qhFjAq+AJzCMpux/rUheFGQJnOLWQaA00x0i4SlC8IjKMFE
 gnO2dEyDX78v8CxIgZFmq5xlcpG+esYsnZyPlnxSG153h0l5Cp36sm3yUhMSnyyHwTHYg2
 RJnQJ+j0Lb10E8huyTQofiDjdhkruqgOW5PKl2PZDMPJbSYEfaskBp1oAIWMsQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 15:34:52 +0100
Message-Id: <DNHZ8619J1KJ.11T9RPMUJIS9V@bootlin.com>
Subject: Re: [PATCH v4 06/32] drm/connector: add
 drm_connector_hdmi_dynamic_init()
Cc: <dri-devel@lists.freedesktop.org>, <imx@lists.linux.dev>,
 <Frank.Li@kernel.org>, "Maxime Ripard" <mripard@kernel.org>, "Javier
 Martinez Canillas" <javierm@redhat.com>
To: <sashiko-reviews@lists.linux.dev>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261125-drm-bridge-hotplug-v4-0-822722850492@bootlin.com>
 <20261125-drm-bridge-hotplug-v4-6-822722850492@bootlin.com>
 <sashiko-outbox-233916@kernel.org>
In-Reply-To: <sashiko-outbox-233916@kernel.org>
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

Hello,

On Wed Nov 25, 2026 at 7:10 PM CET, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] drm/connector: dynamic HDMI init creates non-refcounted
>   drm_property post-reg
> --
>
> commit 3a8f2d8e52f1964bd9a6d73f9170a7532ea70354
> Author: Luca Ceresoli <luca.ceresoli@bootlin.com>
>
> drm/connector: add drm_connector_hdmi_dynamic_init()
>
> This commit adds drm_connector_hdmi_dynamic_init() to initialize dynamica=
lly
> created HDMI connectors for hotpluggable bridges.
>
>> diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_conne=
ctor.c
>> index 20120b6a05d52..021f2e120fdc7 100644
>> --- a/drivers/gpu/drm/drm_connector.c
>> +++ b/drivers/gpu/drm/drm_connector.c
>> @@ -704,6 +704,49 @@ int drmm_connector_hdmi_init(struct drm_device *dev=
,
>>  }
>>  EXPORT_SYMBOL(drmm_connector_hdmi_init);
>>
>> +/**
>> + * drm_connector_hdmi_dynamic_init - Init a preallocated dynamic HDMI c=
onnector
>> + * @dev: DRM device
>> + * @connector: A pointer to the HDMI connector to init
>> + * @funcs: callbacks for this connector
>> + * @hdmi_funcs: HDMI-related callbacks and capabilities for this connec=
tor
>> + * @connector_type: user visible type of the connector
>> + * @ddc: optional pointer to the associated ddc adapter
>> + *
>> + * Initialises a preallocated dynamic HDMI connector. Connectors can be
>> + * subclassed as part of driver connector objects.
>> + *
>> + * See drm_connector_dynamic_init(), the same constraints apply here. T=
his
>> + * is just the HDMI version.
>> + *
>> + * Returns:
>> + * Zero on success, error code on failure.
>> + */
>> +int drm_connector_hdmi_dynamic_init(struct drm_device *dev,
>> +				    struct drm_connector *connector,
>> +				    const struct drm_connector_funcs *funcs,
>> +				    const struct drm_connector_hdmi_funcs *hdmi_funcs,
>> +				    int connector_type,
>> +				    struct i2c_adapter *ddc)
>> +{
>> +	int ret;
>> +
>> +	ret =3D drm_connector_hdmi_sanity_checks(dev, connector, hdmi_funcs, c=
onnector_type);
>> +	if (ret)
>> +		return ret;
>> +
>> +	ret =3D drm_connector_dynamic_init(dev, connector, funcs, connector_ty=
pe, ddc);
>> +	if (ret)
>> +		return ret;
>> +
>> +	ret =3D drm_connector_hdmi_initialize(dev, connector, hdmi_funcs);
>> +	if (ret)
>> +		drm_connector_cleanup(connector);
>> +
>> +	return ret;
>> +}
>> +EXPORT_SYMBOL(drm_connector_hdmi_dynamic_init);
>
> [Severity: High]
> Can drm_connector_hdmi_initialize() be called safely after drm_dev_regist=
er()
> has registered the DRM device?
>
> On a fresh connector, drm_connector_hdmi_initialize() calls
> drm_connector_attach_max_bpc_property() and
> drm_connector_attach_color_format_property(), which create new drm_proper=
ty
> objects via drm_property_create_range() and drm_property_create_enum().
> Because DRM properties are non-refcounted mode objects (obj_free_cb is NU=
LL),
> calling drm_property_create() -> drm_mode_object_add() when dev->register=
ed is
> true triggers:
>
> drivers/gpu/drm/drm_mode_object.c:__drm_mode_object_add() {
> 	WARN_ON(!dev->driver->load && dev->registered && !obj_free_cb);
> }
>
> In addition, drm_property_create() adds the property to
> dev->mode_config.property_list without locking and publishes it in
> dev->mode_config.object_idr before initializing its fields and enum_list,
> allowing a concurrent drm_mode_getproperty_ioctl() to observe an
> uninitialized property.  Finally, drm_connector_cleanup() does not destro=
y
> connector->max_bpc_property or connector->color_format_property, so those
> properties and their mode object IDs are leaked if
> drm_connector_attach_color_format_property() fails or each time an HDMI
> connector is hot-unplugged and re-plugged.

This was a can of worms. In the end I adopted the same approach as DP MST:
create per-drm_device properties for HDMI (max_bpc and color_format) in
dev->mode_config before the drm_Device is registered, and use them later
for all dynamic HDMI connectors.

That will be in v5.

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
