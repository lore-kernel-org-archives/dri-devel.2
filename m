Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363F1606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F2kAEgSp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 972E610F899;
	Tue, 29 Dec 2026 20:05:05 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 292EF10F899
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 20:04:59 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 9979B4E41B2A;
 Tue, 29 Dec 2026 20:04:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 59852604CB;
 Tue, 29 Dec 2026 20:04:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BFBBE11550051; Tue, 29 Dec 2026 21:04:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1798574692; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=62MlN+dTnXIlkvyflcUlRaJuZ/+BnDr24Bu64MUJfhg=;
 b=F2kAEgSpLr283PJN3+0X3v2bZ7+6umAqv77x3FkLmZf763SSq8oOfmQeuhjFHntHl0vvlw
 BcvcpHLonVZf8I8CTZ+GdvDMLRQEbC955hfsZ8HXA/mlilEwJIecs3bL3NBbcdBSSt8ULA
 LkHeSC47jFCtnAonPJzfCZbTF20NbBosEcAu5Wa3n7WYqYSbeF7ikYxTPuWrUTSAb6nsl2
 cyo2h3yTqHoLTsCWRq7s/L+lOzoDi8TRaAmxr3ZZoqXOChbURkdW064kH2PN5g+z4hy+B+
 TpY1dK5yKo+Etlphw+DlknwbBWOK7BTqfQ3f5Z4x8JvZW6vvBsXNhXOlxSmkGQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 21:04:48 +0100
Message-Id: <DNXHIL8FG3KL.1WNHF19D7QUD4@bootlin.com>
Subject: Re: [PATCH v4 30/32] drm/bridge: shutdown encoder and detach
 downstream bridges on bridge unplug
Cc: <dri-devel@lists.freedesktop.org>, <imx@lists.linux.dev>,
 <Frank.Li@kernel.org>, "Maxime Ripard" <mripard@kernel.org>, "Dmitry
 Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Javier Martinez Canillas"
 <javierm@redhat.com>
To: <sashiko-reviews@lists.linux.dev>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261125-drm-bridge-hotplug-v4-0-822722850492@bootlin.com>
 <20261125-drm-bridge-hotplug-v4-30-822722850492@bootlin.com>
 <sashiko-outbox-233990@kernel.org>
In-Reply-To: <sashiko-outbox-233990@kernel.org>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Nov 25, 2026 at 7:28 PM CET, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] drm/bridge: UAF of shared encoder-bridge container in
>   drm_bridge_remove()
> - [High] drm/bridge: TOCTOU race and NULL deref on encoder in
>   drm_bridge_remove()
> - [High] drm/bridge: cross-thread stack tmplist corruption in
>   drm_bridge_detach_from()
> - [Medium] drm/bridge: bridge left on bridge_list during detach in
>   drm_bridge_remove()
> --
>
> commit ed101139b3ca92ec58e58cfca1356ce33f6b56c4
> Author: Luca Ceresoli <luca.ceresoli@bootlin.com>
>
> drm/bridge: shutdown encoder and detach downstream bridges on bridge unpl=
ug
>
> This commit shuts down the encoder pipeline and detaches the removed
> bridge and any downstream bridges from the encoder chain when
> drm_bridge_remove() is called on an attached bridge.
>
>> diff --git a/drivers/gpu/drm/drm_bridge.c b/drivers/gpu/drm/drm_bridge.c
>> index d82e81b26ace2..d942c776db1a9 100644
>> --- a/drivers/gpu/drm/drm_bridge.c
>> +++ b/drivers/gpu/drm/drm_bridge.c
> [ ... ]
>> @@ -547,9 +548,17 @@ static void drm_bridge_detach_from(struct drm_bridg=
e *bridge)
>>   * it won't be found by users via of_drm_find_and_get_bridge(), and add=
 it
>>   * to the lingering bridge list, to keep track of it until its allocate=
d
>>   * memory is eventually freed.
>> + *
>> + * If the bridge is currently attached, also shut down the encoder pipe=
line
>> + * and detach this bridge and the following ones.
>>   */
>>  void drm_bridge_remove(struct drm_bridge *bridge)
>>  {
>> +	if (bridge->encoder) {
>> +		drm_atomic_shutdown_encoder(bridge->encoder);
>> +		drm_bridge_detach_from(bridge);
>> +	}
>
> [Severity: High]
> Does detaching the bridge in drm_bridge_remove() cause a use-after-free o=
f
> the encoder in drivers that embed struct drm_bridge and struct drm_encode=
r
> in the same devm_drm_bridge_alloc() container, such as tidss and meson?

Embedded both these structs in the same struct (single allocation) is not
supported anymore. However it is not creating issues until bridge hotplug
is used.

So, considering a conversion of all the affected drivers (about 6 or so) is
not realistic, I think the only option is ignoring this reported issue:
when users of one such driver will need bridge hotplug, they will first
change the allocation strategy.

Adding a warning if hotplug happens while allocations are in the same
struct would be nice, but I'm not sure it can be implemented in a simple
way.

> [Severity: High]
> Can concurrent calls to drm_bridge_detach_from() on two bridges in the
> same chain corrupt the stack list head in the upstream caller?

For this and the following issues I am queing various changes for v5,
mostly involving taking bridge_mutex and encoder->bridge_chain_mutex to
serialize code that might observe an inconsistent status.

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
