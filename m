Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E44606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 17:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifLj+Uaz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B7FC210E200;
	Thu, 31 Dec 2026 17:29:44 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A3A610E397
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 17:29:38 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4f156d4b91cso3436210f8f.3
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 09:29:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798738177; x=1799342977; darn=lists.freedesktop.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=CubyyJbfRewuND8Qh/UdIbWeFsR9fKjBfJTKJOGQV4M=;
 b=ifLj+UazugR5zNoC/IsbRXs91ZtRTVeaFZvLbi1KOjtzkezlce83i1LshIVtx5ZPzp
 Cugsq4jv5YO9M5w1+FnAjmy+d+8wfOZioYk1LbDsnl5GbxfbKCuvVPLI+BLCjmKK1Lw5
 XXudkMBfnhwKP7pMX0AJESl99qeTCSBW56cn+Q2Ix/zsOY/RAD+pk/5aa9evdwI5mutj
 Y2IFUP1R5yTQ/ZQFT8Xn8eMUhXPFe4ioJvzP3f02kPLlO82TOHzPnt6llTZUOh/+pGi7
 1se2mEYDF5iQQCb5xo4wjrQ0dsBHIofAme7K9IPlEJ+AuwO010SuHLxX4cibZB5t2Un0
 Fqhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798738177; x=1799342977;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CubyyJbfRewuND8Qh/UdIbWeFsR9fKjBfJTKJOGQV4M=;
 b=1+7dgtrbufdcvZmZP8O0q+1ldN2UsanqP6YE2EwRKcA5i6tvs+h9X0AM4opsMTXwM9
 xRjm6oIT2+9VAZxsbDIKd2NWYdjzJhsL4EGxj8jEp097ZsytJrX7EWRX82rKao8pgFR+
 /rGSnWDhcHIBIB6qdYJDJrsyfiB56CIwGMujCVf4mA9u14L+VXWSEjHet1iz3Dduc4lC
 deygjLtw8ykPj3+fsrg4TpWDCy6U7FZgO8B0l9g5aiqA4RtKtHGNxrN9MP6Mz1EhXPIj
 ANdB5oRkdwhI15UbTVKo5VnPfFiKMt4AY0IDeleRajV0dwPCw1be6uIaH8ShZesjCfAl
 Mw6Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFZVzn2HQaFrrLsh7z+yKKsh/Bdjkkur5wXLiTWgpP9Yuh94C3FoRxwxEj3G5UejiN40Ej4GFjtLXg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGObQwTw5nCUT4lKfl0pGh8Z0uf3SCBfy+kQnq3gKxOQMTqQc+y
 QEVVpd3DlL6JHbHGRiFPt2u3SbAsTXaHcz7FWIY3OXId3f0DimKOZaM=
X-Gm-Gg: AZFdTZesu5OwCOYHf2Ju2MALlUjII+r/N4qsxpO0NpW45yLV1/vjtLMpfKq8JUPIpGF
 7PUUhsP+kuenMOf6YnPioWkGAYFixJtQNVpUrDaGa56QdYb42mWDDl5Vgkzp+4lriagrM88nrVi
 cn+MK1L1NVF6R0AqAEQhlupuOlLZMkv64z6lBzdJidAsKL9qkaNhnOagnE8Rcr/TojUtHSdGwng
 6Z7q+cuzS/5GhlRZlkOjurgjvqHR4iKISRPiym8Y0IktX2w+ZxsSpAFua5ZWafg3fFpQF4xgJ5I
 4orfYGg69izQyvS7J/jh27vvHiB9ycHxM9A9BSf0VkEtqRshvE/x2JXRWY2ULj3ucxXMmYFBptq
 drzrwmW0uGKCvLFYTPswleVyD6EDaR51AwFyO59wBkIJ6rNPMofm9NNM7mywFexppw/eIXMqIcc
 /NnlNr0sMZcE8slL173JMp9uXMo1RhDUHMEmmxOsBn4L2Rfjs4e+Brp4vC9lALE+AuHD7H9FNUC
 ncboSENQNRbBkptp98y1W8xdWhteYQjYGqgjiubFCM6tfHugfaERR+UkvFqZ/pMjE3ekWR5O5VI
 YSU7F1ZdImBrrcI6GLkXZfeHmcp6ZKpGy8G4w+RJ5ae/S0Fh2k22P8/MDErmo5YbQdsSTmW5NsX
 bEPRv6IFwkYKJqU+nEWD8nnVVfIHOigkoQ6Kf0GaxhZPTZEvZLkq8
X-Received: by 2002:a05:600c:4e91:b0:4bd:b6b5:6a33 with SMTP id
 5b1f17b1804b1-4bdcf8bd5f0mr492345205e9.7.1798738176890; 
 Thu, 31 Dec 2026 09:29:36 -0800 (PST)
Received: from smtpclient.apple ([151.57.14.169])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8187493sm60620856f8f.33.2026.12.31.09.29.34
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 31 Dec 2026 09:29:36 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 06/27] drm/display: hdmi-state-helper: Support HDMI 2.1
 FRL mode validation
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <c8fa0d43-fdb1-4745-bf2f-952105a427ae@collabora.com>
Date: Thu, 31 Dec 2026 18:29:24 +0100
Cc: Helge Deller <deller@gmx.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Sandy Huang <hjc@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>, kernel@collabora.com,
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <286C38F7-281F-4A74-99E5-ADC93542B73C@gmail.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-6-ec4c74878c2e@collabora.com>
 <20261226080445.59967-1-pavone.lawyer@gmail.com>
 <c8fa0d43-fdb1-4745-bf2f-952105a427ae@collabora.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

You're right, I missed that path. If the committed state has scrambling =
or FRL, the reconnect already does the modeset, so my hunk isn't needed =
for the case I described.
The only gap I still see is a mode that runs on TMDS at 340 MHz or less, =
without scrambling. drm_connector_hdmi_sync_scdc() returns early there. =
If the new sink supports FRL and its max TMDS clock is below that rate, =
the next commit with the same mode switches the config to FRL without a =
modeset. This is again from reading the code, and I don't know of a =
display like that, so it probably belongs with your theoretical cases.
I can test the next version on my ROCK 5B+ with an LG C1.

Happy new year!

Sav

> Il giorno 31 dic 2026, alle ore 17:50, Cristian Ciocaltea =
<cristian.ciocaltea@collabora.com> ha scritto:
>=20
> Hi Francesco,
>=20
> On 12/26/26 10:04 AM, Francesco Saverio Pavone wrote:
>> Hi Cristian,
>>=20
>> On 2026-12-23, Cristian Ciocaltea wrote:
>>> + return hdmi_frl_config_from_bandwidth(frl_gbps,
>>> +       &conn_state->hdmi.frl_rate_per_lane,
>>> +       &conn_state->hdmi.frl_lanes);
>>=20
>> These two can change while the mode, the bpc and the format stay the
>> same, for example when a new EDID moves a mode from TMDS to FRL.
>> drm_atomic_helper_connector_hdmi_check() doesn't compare them, so =
there
>> is no modeset and the link keeps its old setup. sashiko reported this =
as
>> well [1][2].
>>=20
>> I carry this on top of your branch. Feel free to fold it in:
>>=20
>> @@ int drm_atomic_helper_connector_hdmi_check(struct drm_connector =
*connector,
>> if (old_conn_state->hdmi.broadcast_rgb !=3D =
new_conn_state->hdmi.broadcast_rgb ||
>>     old_conn_state->hdmi.output_bpc !=3D =
new_conn_state->hdmi.output_bpc ||
>> -     old_conn_state->hdmi.output_format !=3D =
new_conn_state->hdmi.output_format) {
>> +     old_conn_state->hdmi.output_format !=3D =
new_conn_state->hdmi.output_format ||
>> +     old_conn_state->hdmi.frl_rate_per_lane !=3D =
new_conn_state->hdmi.frl_rate_per_lane ||
>> +     old_conn_state->hdmi.frl_lanes !=3D =
new_conn_state->hdmi.frl_lanes) {
>>=20
>> This comes from reading the code. I run with the change, but I =
haven't
>> tested that EDID switch by itself.
>=20
> The FRL config in the connector state is only the initial target for =
link
> training, while the trained rate is tracked separately.  A sink swap =
resets its
> SCDC FRL_Rate/Scrambling_Enable, which drm_connector_hdmi_sync_scdc() =
detects on
> reconnect and forces a full modeset via =
drm_atomic_helper_reset_crtc(),
> recomputing the FRL config from the new EDID. =20
>=20
> Hence, the scenario above should already be covered for any mode that =
requires
> scrambling or FRL.  However, there are additional (mostly theoretical) =
use cases
> which are not properly handled.  I've yet to dig into all the Sashiko =
findings,
> so we might eventually need to extend the atomic check, among other =
things.
>=20
> Cristian


