Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8338A606A684
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 22:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9sW9/3Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB61C10EA2C;
	Fri,  1 Jan 2027 22:19:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8655210EA2C
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 22:19:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7AF4360018;
 Fri,  1 Jan 2027 22:19:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BC801F000CA;
 Fri,  1 Jan 2027 22:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798841946;
 bh=kQVTB2B7h/Oyl8GUN2dpKdWMK1hlHIoLlKUep1/GeFw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=d9sW9/3Qg5CtwzIghNuap5Hn3OPvHrCzoeqwjwg1DDwOEHanT9tdQ9FJWXo0yQbmk
 ss12FoparRecJq15DGSgWUIIE9Xb5gMpnV//ZZFK/Az48KyOxzF/d/sPz+3rsxVOcI
 diwiLoj5W0XyIP48OGI7hwEJtmbd8eQuv7I1SByQ2ojoWeBQAvee9QgL/4nSeFONgb
 t5fo/+b3uytJDO3vvJblOjwRm1x7ffGbHjH8NM4rgHBuz2olo6B4SqUJvMZMUKew+i
 ghX29q0rGe3XkaVIiiD3BtrG0Zmh5Nzgy8NwT6p/fjfiPdWLyMaZb92VD5cIcY7nc9
 FxQXcGSzuCgnA==
Message-ID: <sashiko-outbox-295058@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/mediatek: mtk_hdmi: Signal plug-in again once
 the bridge is enabled
To: "Paul Menzel" <pmenzel@molgen.mpg.de>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270101220602.159297-2-pmenzel@molgen.mpg.de>
References: <20270101220602.159297-1-pmenzel@molgen.mpg.de>
 <20270101220602.159297-2-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 22:19:05 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/mediatek: premature detect plugged_cb() suppresses
  post-enable jack event
- [Medium] drm/mediatek: missing codec disconnect in
  mtk_hdmi_bridge_atomic_disable()
--

commit 8f8e3d39383d852a643bdd0f0960e47bb9ac4059
Author: Paul Menzel <pmenzel@molgen.mpg.de>

drm/mediatek: mtk_hdmi: Signal plug-in again once the bridge is enabled

This commit calls mtk_hdmi_update_plugged_status() at the end of
mtk_hdmi_bridge_atomic_enable() so hdmi-codec re-reads the ELD once the
bridge is enabled.

> diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi.c b/drivers/gpu/drm/mediat=
ek/mtk_hdmi.c
> index 0001542f42027..4ce7992f1dd32 100644
> --- a/drivers/gpu/drm/mediatek/mtk_hdmi.c
> +++ b/drivers/gpu/drm/mediatek/mtk_hdmi.c
> @@ -1067,6 +1067,9 @@ static void mtk_hdmi_bridge_atomic_enable(struct dr=
m_bridge *bridge,
>  	mtk_hdmi_send_infoframe(hdmi, &hdmi->mode);
> =20
>  	hdmi->enabled =3D true;
> +
> +	/* The ELD is only available from now on, so let the codec read it. */
> +	mtk_hdmi_update_plugged_status(hdmi);
>  }

[Severity: Medium]
Does calling mtk_hdmi_update_plugged_status() here still miss notifying
userspace audio daemons via the HDMI jack when a display is plugged in
before modeset?

On hotplug, mtk_hdmi_hpd_event() calls mtk_hdmi_update_plugged_status()
while hdmi->enabled is false.  Because it only checks mtk_cec_hpd_high(),
plugged_cb(true) runs with an all-zero ELD and sets hcp->jack_status to
SND_JACK_AVOUT.

When mtk_hdmi_bridge_atomic_enable() later calls
mtk_hdmi_update_plugged_status() again, hcp->eld is populated, but
hdmi_codec_jack_report() suppresses snd_soc_jack_report() because
hcp->jack_status is already SND_JACK_AVOUT:

sound/soc/codecs/hdmi-codec.c:hdmi_codec_jack_report() {
	if (jack_status !=3D hcp->jack_status) {
		if (hcp->jack)
			snd_soc_jack_report(hcp->jack, jack_status, SND_JACK_AVOUT);
		hcp->jack_status =3D jack_status;
	}
}

Because hdmi-codec sends no separate ELD kcontrol notification, userspace
audio daemons see an empty ELD on plug-in and get no event once the real
ELD is ready.  Gating plugged_cb() on hdmi->enabled rather than signaling
it from mtk_hdmi_detect() would avoid the premature jack event.

[Severity: Medium]
Should mtk_hdmi_bridge_atomic_disable() also signal disconnect to
hdmi-codec now that ELD availability is tied to bridge enablement?

When the output is disabled with the cable still connected (such as on
DPMS off or suspend), mtk_hdmi_bridge_atomic_disable() clears
hdmi->enabled and hdmi->curr_conn without notifying hdmi-codec, leaving
SND_JACK_AVOUT and stale ELD data active while get_eld() returns zeros.

In addition, if mtk_hdmi_bridge_detect() runs while disabled with HPD
high, plugged_cb(true) wipes hcp->eld to zeros while leaving
SND_JACK_AVOUT asserted.

Conversely, on a forced-on connector without HPD high, this new call in
mtk_hdmi_bridge_atomic_enable() sees mtk_cec_hpd_high() return false and
signals disconnect right after enabling the bridge.

Notifying plugged state symmetrically on bridge enable and disable, as
dw-hdmi.c and mtk_dp.c do, would keep codec state aligned with the bridge.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101220602.1592=
97-1-pmenzel@molgen.mpg.de?part=3D2
