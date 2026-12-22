Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A93BC606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LHW6DIxM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1715110E843;
	Tue, 22 Dec 2026 15:38:23 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBABD10E843
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 15:38:15 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 61FD8C072B7;
 Tue, 22 Dec 2026 15:38:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 03B70602E5;
 Tue, 22 Dec 2026 15:38:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DDFAF103C1953; Tue, 22 Dec 2026 16:37:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797953886; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=IZMVfrwkWozSul6uKdh8ww0nsHvvhT5VsPqexsi5gM8=;
 b=LHW6DIxMpbl0VP3zPCYuzd3xNtUtgnadCcdmYhemjQai02YhTfj6mhUuE5roExdjpbes89
 Pi2+QihHRGVR0XNsWgkP1+UCFda7Dmro9rsEnTdsiq7N8/ZcjUq32E2Kk4nLq+hm4me6HG
 NmRDnEyNe4lZUsS3aQIJ/v8eKLd87CJ46LUDlZhPojhTn20BsYFOTGgyBuC4WizXAuxVfV
 BF6M/HM+fs/tbhudzQXS+IAqz/LlHBKfLgwtNYh/ryqbs1F+2GmdO1Gs28exzdx7KJyOsC
 lzxcUnK9ACWMpfQQX9R3+zUug6HxLAEfIk5BYunjTlY0EqsRdkFRwnDe5FYHdg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:37:52 +0100
Message-Id: <DNRDGEHU8FN6.378F5XUX8D30K@bootlin.com>
Cc: "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Thomas
 Zimmermann" <tzimmermann@suse.de>, "David Airlie" <airlied@gmail.com>,
 "Simona Vetter" <simona@ffwll.ch>, "Andrzej Hajda"
 <andrzej.hajda@intel.com>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Robert Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman" <jonas@kwiboo.se>,
 "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Inki Dae"
 <inki.dae@samsung.com>, "Jagan Teki" <jagan@amarulasolutions.com>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Jessica Zhang"
 <jesszhan0024@gmail.com>, "Douglas Anderson" <dianders@chromium.org>,
 "Marek Vasut" <marex@denx.de>, "Stefan Agner" <stefan@agner.ch>, "Frank Li"
 <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam" <festevam@gmail.com>,
 "Javier Martinez Canillas" <javierm@redhat.com>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Hui Pu" <Hui.Pu@gehealthcare.com>,
 "Ian Ray" <ian.ray@gehealthcare.com>, "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <imx@lists.linux.dev>,
 <linux-arm-kernel@lists.infradead.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>, "Maxime Ripard"
 <mripard@kernel.org>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 31/32] drm: drm_hotplug_helper: new helper to
 implement bridge hotplug
X-Mailer: aerc 0.22.0
References: <20261125-drm-bridge-hotplug-v4-0-822722850492@bootlin.com>
 <20261125-drm-bridge-hotplug-v4-31-822722850492@bootlin.com>
 <aw7m_cP9NsaKr2Vq@houat> <DNR5Y28BQI4O.1C8YBPDNVFFBK@bootlin.com>
In-Reply-To: <DNR5Y28BQI4O.1C8YBPDNVFFBK@bootlin.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maxime,

On Tue Dec 22, 2026 at 10:44 AM CET, Luca Ceresoli wrote:
> Hi Maxime,
>
> On Tue Dec 1, 2026 at 5:06 PM CET, Maxime Ripard wrote:
>> On Wed, Nov 25, 2026 at 06:50:44PM +0100, Luca Ceresoli wrote:
>>> Add a new helper to support cards implementing hotpluggable drm_bridges=
.
>>>
>>> drmm_hotplug_helper_init() registers to get notified of relevant events=
 and
>>> react by creating a bridge (if the pipeline is complete in the hardware=
)
>>> and destroying it on bridge removal.
>>>
>>> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
>
> ...
>
>>> --- a/MAINTAINERS
>>> +++ b/MAINTAINERS
>>> @@ -8219,6 +8219,14 @@ F:	Documentation/devicetree/bindings/npu/rockchi=
p,rk3588-rknn-core.yaml
>>>  F:	drivers/accel/rocket/
>>>  F:	include/uapi/drm/rocket_accel.h
>>>
>>> +DRM BRIDGE HOTPLUG HELPER
>>> +M:	Luca Ceresoli <luca.ceresoli@bootlin.com>
>>> +S:	Maintained
>>> +T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
>>> +F:	Documentation/devicetree/bindings/display/bridge/
>>> +F:	drivers/gpu/drm/display/drm_hotplug_helper.c
>>> +F:	include/drm/drm_hotplug_helper.h
>>> +
>>
>> I don't think we want to add a new maintainer entry for each new file we
>> create under drivers/gpu/drm.
>
> I can drop this of course. But that'd mean I am not listed as maintainer =
of
> this file, potentially not receiving patches against it. Will that be OK?
>
> ...
>
>>> +/*
>>> + * True if the encoder bridge chain is complete, i.e. the last bridge =
in
>>> + * the chain is the last bridge expected in the hardware (e.g. a panel=
).
>>> + */
>>> +static bool drm_hotplug_helper_bridge_chain_is_complete(struct drm_hot=
plug_helper *hotplug_helper)
>>> +{
>>> +	struct drm_bridge *last_bridge __free(drm_bridge_put) =3D
>>> +		drm_bridge_chain_get_last_bridge(hotplug_helper->encoder);
>>> +	struct drm_device *drm =3D hotplug_helper->encoder->dev;
>>> +
>>> +	/* We expect at least one bridge */
>>> +	if (!last_bridge) {
>>> +		drm_dbg_driver(drm, "no bridges in pipeline (yet)\n");
>>> +		return false;
>>> +	}
>>> +
>>> +	struct drm_bridge *next_bridge __free(drm_bridge_put) =3D
>>> +		drm_bridge_get_next(last_bridge);
>>> +
>>> +	/* No next bridge expected, pipeline is complete */
>>> +	if (!next_bridge) {
>>> +		drm_dbg_driver(drm, "pipeline complete\n");
>>> +		return true;
>>> +	}
>>> +
>>> +	/* Next bridge expected but not there now, pipeline incomplete */
>>> +	if (next_bridge =3D=3D ERR_PTR(-ENODEV)) {
>>> +		drm_dbg_driver(drm, "pipeline not (yet) complete\n");
>>> +		return false;
>>> +	}
>>
>> I'd drop these yet. We don't know if it ever will be here, so I think
>> it's more confusing than anything.
>
> What would you drop exactly? The -ENODEV? The -ENODEV and the following?
>
> It's true that cases after the "return true" are not happening on my
> specific hardware, so I'm OK to drop them and re-add them later as needed
> for othe hardware. I'd just need to better understand what you mean.
>
>>> +	/* Unexpected error */
>>> +	if (IS_ERR(next_bridge))
>>> +		drm_warn(drm, "%s error %pe\n", __func__, next_bridge);
>>> +
>>> +	/* next_bridge is valid, but not (yet|anymore) in chain */
>>> +	return false;
>>> +}
>
> ...
>
>>> +static int drm_hotplug_helper_handle_event(struct notifier_block *nb,
>>> +					   unsigned long event, void *data)
>>> +{
>>> +	struct drm_hotplug_helper *hotplug_helper =3D
>>> +		container_of(nb, struct drm_hotplug_helper, drm_event_nb);
>>> +	struct device *dev =3D hotplug_helper->encoder->dev->dev;
>>> +
>>> +	guard(mutex)(&hotplug_helper->event_mutex);
>>> +
>>> +	dev_dbg(dev, "received event %lu\n", event);
>>> +
>>> +	switch (event) {
>>> +	case DRM_BRIDGE_ADDED:
>>> +	case DRM_MIPI_DSI_ATTACHED:
>>> +		/*
>>> +		 * A bridges hot-plugged, try adding the
>>> +		 * drm_bridge_connector
>>> +		 */
>>> +		drm_hotplug_helper_try_complete(hotplug_helper);
>>> +		break;
>>
>> I'm still not quite sure why we need to special-case MIPI-DSI here. If
>> the bridge is added, then who cares about the bus it's using?
>
> The bus type does not matter indeed, but the event order matter.
>
> Consider this case:
>  - the last fixed bridge is a DSI host, e.g. samsung-dsim
>  - the first in the hot-plugged addon is the DSI device, e.g. ti-sn65dsi8=
6
>
> Here the samsung-dsim calls drm_bridge_add() too early, when next_bridge =
is
> not set and thus the attach chain cannot complete. DSI attach happens
> later, when everything is in place.
>
> For more details, the event sequence is:
>
>  ti_sn_bridge_probe
>  -> mipi_dsi_attach
>     -> samsung_dsim_host_attach
>     .  -> drm_bridge_add
>     .  .  -> drm_hotplug_helper_handle_event(DRM_BRIDGE_ADDED)
>     .  .     -> tries to attach the hotplugged chain, but
>     .  .	-> samsung_dsim_attach()
>     .  .           finds next_bridge=3D=3DNULL -> -EINVAL
>     .  -> sets dsi->bridge.next_bridge =3D next_bridge
>     .  -> mipi_dsi_host_register
>     -> drm_hotplug_event_notifier_notify(DRM_MIPI_DSI_ATTACHED)
>        -> tries to attach the hotplugged chain, and now
>           -> samsung_dsim_attach() succeeds (next_bridgeis set)

After thinking more about this, and reading the issue reported by sashiko
about patch 25 [0], I realized I could just move the
dsi->bridge.next_bridge assignment eariler in samsung_dsim_host_attach(),
just before drm_bridge_add().

I was skeptical about this because it emits the _ADDED event before doing
all the initializations. But based on code inspection and runtime tests, it
seems to be working.

That means the samsung-dsim might just not need the _DSI_ATTACHED event.

However...

> Other DSI host drivers, such as nwl-dsi, call drm_bridge_add() in their
> probe function, so a DRM_BRIDGE_ADDED is not emitted at all on hotplug, a=
nd
> DRM_MIPI_DSI_ATTACHED is the only emitted event.

...drivers such as nwl-dsi will still need it.

Maxime, would you like the _DSI_ATTACHED event to be removed, to be later
introduced if/when needed by other drivers?

[0] https://sashiko.dev/#/patchset/20261125-drm-bridge-hotplug-v4-0-8227228=
50492@bootlin.com?part=3D25

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
