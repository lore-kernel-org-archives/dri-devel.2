Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCADF606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:08:21 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C39310E1DA;
	Thu, 10 Dec 2026 19:08:21 +0000 (UTC)
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB9E010E1DA
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 19:08:19 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.1)
 (envelope-from <daniel@makrotopia.org>) id 1xbhtm-000000006Ac-2lSF;
 Thu, 10 Dec 2026 19:07:58 +0000
Date: Thu, 10 Dec 2026 19:07:55 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: sashiko-bot@kernel.org
Cc: Frank Zhang <rmxpzlb@gmail.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Sandy Huang <hjc@rock-chips.com>,
 Heiko =?iso-8859-1?Q?St=FCbner?= <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Detlev Casanova <detlev.casanova@collabora.com>,
 Sugar Zhang <sugar.zhang@rock-chips.com>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/bridge: dw-hdmi-qp: Skip audio infoframe clear when
 off
Message-ID: <179692929240.1375443.1580997866861419125@makrotopia.org>
References: <0a97c0848f480651ae1cc53ca461f0373d5fa481.1796609448.git.daniel@makrotopia.org>
 <sashiko-outbox-258570@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-258570@kernel.org>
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 11:16:37AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can this unlocked check on hdmi->tmds_char_rate race with PHY power-off
> in dw_hdmi_qp_bridge_atomic_disable() or PHY power-on in
> dw_hdmi_qp_bridge_atomic_enable()?

Yes. The test only narrows the window. atomic_disable() clears
tmds_char_rate and calls phy.ops->disable() without taking any lock the
ALSA path holds, so a PCM close running at the same time can pass the
test and still reach PKTSCHED_PKT_EN after the PHY is off. The existing
tests in dw_hdmi_qp_audio_enable(), dw_hdmi_qp_audio_prepare() and
dw_hdmi_qp_audio_disable() have the same gap, and atomic_enable()
publishes tmds_char_rate before phy.ops->init().

> Publishing hdmi->tmds_char_rate only after a successful
> hdmi->phy.ops->init() and serializing it with PHY power transitions under
> a lock ordered consistently with connector->hdmi.infoframes.lock would
> close both windows.

Frank Zhang's v8 [1] does that. It writes tmds_char_rate under
hdmi->mutex after phy.ops->init() and clears it under the same mutex
before phy.ops->disable(), and every audio and audio infoframe callback
tests it with hdmi->mutex held around its register accesses. The
infoframe paths take connector->hdmi.infoframes.lock first and
hdmi->mutex inside it, and atomic_enable() releases hdmi->mutex before
drm_atomic_helper_connector_hdmi_update_infoframes(), so the order is
the same everywhere.

Its dw_hdmi_qp_bridge_clear_audio_infoframe() contains the early return
this patch adds, under the lock. v8 was posted two days before this
patch and I missed it. Please consider this patch withdrawn in favour of
Frank's.

> [Severity: Medium]
> Does returning early here leave stale audio packet enable bits in
> PKTSCHED_PKT_EN active after the next DPMS wake?

As far as the code goes, yes, provided PKTSCHED_PKT_EN keeps its value
while the HDPTX PHY is off. I have not checked that on hardware. After a
PCM close during DPMS off, the clear callback returns early and
dw_hdmi_qp_audio_disable_regs() is skipped as well, so on wake the ACR,
AUDS and AUDI enables are still set while no stream is open. v8 returns
early in the same place and behaves the same way.

The next prepare goes through dw_hdmi_qp_bridge_write_audio_infoframe(),
which clears and rewrites the infoframe and the enables, so the stale
state lasts until audio is opened again. Which state is intended after a
close is not clear from the driver either: the comment in
dw_hdmi_qp_audio_disable_regs() says ACR, AUDI and AUDS stay on after a
close for sink compatibility, while the clear callback switches them off
on every close with the display on.

Frank, Cristian: which of the two do you consider correct? If it is
"off", clearing the three bits in atomic_disable() before
phy.ops->disable() would make the DPMS case match, and it could go on
top of v8.

[1] https://lore.kernel.org/all/20261207102634.179537-1-rmxpzlb@gmail.com/

Daniel
