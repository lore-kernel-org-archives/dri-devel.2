Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A0B606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 22:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fgb+AVj7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19EF310E5CD;
	Fri,  1 Jan 2027 22:15:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D33D310E5CD
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 22:15:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 70E7C40E18;
 Fri,  1 Jan 2027 22:15:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 410471F000C4;
 Fri,  1 Jan 2027 22:15:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798841718;
 bh=49osPfJVExsgRtNGTR19gMoZH4gqqMyVVFriDjdBT5U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Fgb+AVj7Txns/h1Lck789JDSe+P29KPHUQ+moZSJXJmzN4SaKPRezXljCjsqmgAfN
 ZhAYRHoOZ7kaNKowEB6MdDtDpwaCGhJk1tHHB6jshfnXT39HCKXuKobvmveFu0zEBf
 qbd1n14rxUzPb+oC39cMxwxfe3UFW2slYiwZjS24f+nDbGawKl2f/wAM+nYrZdELzH
 N5WeN1RJJbO8ofrAqfBxSogVJjqvO/ySem/pbwJzpsRN8FWPSDav0a8+iafAE7lzTB
 SGweBT72eUb64K/6ht9Q/ZceWNf2+EZLek7PbmJHghFUrObxJ97PqEMnlsQlrYN0NT
 5ZhCYx4Q3POxQ==
Message-ID: <sashiko-outbox-295056@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/mediatek: mtk_hdmi: Fix NULL pointer race when
 reading the ELD
To: "Paul Menzel" <pmenzel@molgen.mpg.de>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270101220602.159297-1-pmenzel@molgen.mpg.de>
References: <20270101220602.159297-1-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 22:15:17 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/mediatek: incomplete lockless sync of curr_conn and
  enabled for ELD
--

commit 1ce9e969effd3633c17f8efac9da8ffc4c0612a8
Author: Paul Menzel <pmenzel@molgen.mpg.de>

drm/mediatek: mtk_hdmi: Fix NULL pointer race when reading the ELD

This commit reorders clearing hdmi->enabled before hdmi->curr_conn in
mtk_hdmi_bridge_atomic_disable() and uses WRITE_ONCE()/READ_ONCE() with a
NULL check on curr_conn in mtk_hdmi_audio_get_eld() to prevent a NULL
pointer dereference when reading the ELD during output disable.

> diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi.c b/drivers/gpu/drm/mediat=
ek/mtk_hdmi.c
> index 781177a1f190f..0001542f42027 100644
> --- a/drivers/gpu/drm/mediatek/mtk_hdmi.c
> +++ b/drivers/gpu/drm/mediatek/mtk_hdmi.c
> @@ -1010,9 +1010,10 @@ static void mtk_hdmi_bridge_atomic_disable(struct =
drm_bridge *bridge,
>  	clk_disable_unprepare(hdmi->clk[MTK_HDMI_CLK_HDMI_PIXEL]);
>  	clk_disable_unprepare(hdmi->clk[MTK_HDMI_CLK_HDMI_PLL]);
> =20
> -	hdmi->curr_conn =3D NULL;
> -
>  	hdmi->enabled =3D false;
> +
> +	/* Pairs with the READ_ONCE() in mtk_hdmi_audio_get_eld() */
> +	WRITE_ONCE(hdmi->curr_conn, NULL);
>  }
> =20
>  static void mtk_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridg=
e,
> diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi_common.c b/drivers/gpu/drm=
/mediatek/mtk_hdmi_common.c
> index 8e8ea4111351f..0d3d5db441602 100644
> --- a/drivers/gpu/drm/mediatek/mtk_hdmi_common.c
> +++ b/drivers/gpu/drm/mediatek/mtk_hdmi_common.c
> @@ -179,9 +179,11 @@ EXPORT_SYMBOL_NS_GPL(mtk_hdmi_audio_params, "DRM_MTK=
_HDMI");
>  int mtk_hdmi_audio_get_eld(struct device *dev, void *data, uint8_t *buf,=
 size_t len)
>  {
>  	struct mtk_hdmi *hdmi =3D dev_get_drvdata(dev);
> +	struct drm_connector *conn =3D READ_ONCE(hdmi->curr_conn);
> =20
> -	if (hdmi->enabled)
> -		memcpy(buf, hdmi->curr_conn->eld, min(sizeof(hdmi->curr_conn->eld), le=
n));
> +	/* The bridge can be disabled at any time, so check the pointer, too. */
> +	if (hdmi->enabled && conn)
> +		memcpy(buf, conn->eld, min(sizeof(conn->eld), len));
>  	else
>  		memset(buf, 0, len);

[Severity: Medium]
Is this lockless synchronization of hdmi->curr_conn and hdmi->enabled
sufficient without memory barriers or coverage of the other writers?

hdmi->enabled is still read and written with plain accesses and no barriers,
so on weakly ordered ARM/ARM64 CPUs the store order in
mtk_hdmi_bridge_atomic_disable() is not guaranteed to be observed by
concurrent readers and leaves data races for KCSAN.

Reading hdmi->curr_conn before hdmi->enabled also races with
mtk_hdmi_bridge_atomic_enable(), which writes them in the same order:

CPU0                                  CPU1
mtk_hdmi_audio_get_eld()              mtk_hdmi_bridge_atomic_enable()
  conn =3D READ_ONCE(hdmi->curr_conn)
    /* sees NULL */
                                        hdmi->curr_conn =3D ...
                                        hdmi->enabled =3D true
  if (hdmi->enabled && conn)
  memset(buf, 0, len)  <-- zeroed ELD while enabled

In addition, mtk_hdmi_bridge_atomic_enable() and
mtk_hdmi_v2_bridge_pre_enable() (which shares mtk_hdmi_audio_get_eld()) sti=
ll
write hdmi->curr_conn with plain stores, and mtk_hdmi_v2_bridge_disable()
never clears hdmi->curr_conn to NULL.

Since hdmi_codec_startup(), plugged_cb(), and the bridge atomic callbacks
all run in sleepable context, a dedicated mutex in struct mtk_hdmi (separate
from update_plugged_status_lock to avoid self-deadlock via plugged_cb()) can
serialize enabled, curr_conn, and ELD reads across both v1 and v2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101220602.1592=
97-1-pmenzel@molgen.mpg.de?part=3D1
