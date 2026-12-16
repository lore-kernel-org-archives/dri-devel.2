Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3D0606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=ZuSSiED9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F346B112D47;
	Thu, 17 Dec 2026 08:04:23 +0000 (UTC)
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com
 [209.85.208.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D999210E43B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:55:13 +0000 (UTC)
Received: by mail-ed1-f46.google.com with SMTP id
 4fb4d7f45d1cf-6c30ea07359so2757370a12.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:55:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797418512; cv=none;
 d=google.com; s=arc-20260327;
 b=W+Q1TcDQMBp6HELXI08WPwv95RWW0cQHHirDe47kowzkWQ7RRj1rQmu9rLmZoHCMIB
 u29LtA7QkRPetPiZ0nDBKRvR2aI6mGEKeafI7QW2WleeQkuIZmhA6ZAM8I5Hp8y7BjZO
 3g0CZtQAwfhhlSh/NfcvPF+cfuzDTvGVJyo7WGwxtgeQH8YC3mfWtkow+eRYV6TZ55Ax
 08lrzfEyL42YPZoBqEG3FW+qowjnTeUBWAjJz0Xu3cv32i2+XGnaepLM9FKu0wgefg3T
 3N/HZR/iBLLC5ZPXpmJbadue37wzaoYBdnGhR7cyN8IzYVZ90eTnXz1UQt5KzJELdHCU
 rweA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=0bPyuQPCzJBxCR1N5eb+O1DD2CSr4sSv57kpcTI8AoI=;
 fh=6LAFZzDgcrxFDpnjnHugoiPi9/xGVgzHelYhXHT1Qr4=;
 b=g6oJ0g3OkK/HTQ0y53AAhTP+tEwsBS3IAQUL35sFOQiItUferL146f1xfVbTIR3O6b
 FRWqp+cGKth2z8DJJND4Vb0Mu5T1almvpoqxCWavxFePGPCNPCWIiL242cwWB/D6AU2m
 YpalqXroxa1pCO+by+93X5xn99QBBPPqgiUFgSglH0tSpeMZjnj/AH1XA6JP739fGryj
 zgSqa57IswLSROgQEUUHEMc7XXjX9V3MLOEAez9I/RmqfmLYaP9VVrChB5mV4sQh8zBs
 dUosFRJvfNB/8ylSrlywOIH0blTmouYCnXw1oQ9CGT0QeKcBE2f1emqmqXefvZLN9a6w
 3QyA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=nadox.se; s=google; t=1797418512; x=1798023312; darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0bPyuQPCzJBxCR1N5eb+O1DD2CSr4sSv57kpcTI8AoI=;
 b=ZuSSiED9OgjoiY8mcJMKmhV43ypyNc9WlpzULlohDRqoMYMXOgH2hTIrMgj51J/UEx
 Ks4Lr3fghR8ypmqK+P0pnfeR6nUYKBVNQtcdzOvAR/ySVkC94AmEIuYLSgCdwE939fSE
 q6RpI7j7c9liJ1GKLKG0O2C0+MCgxctCHtjk2l/DJkAhg5hQD2ocueZ8z6e6g8Xjyq4b
 AVtafG+4b7+MnxwpGolohLCkqneFYtCl1p1gN/c9+9zLGJebne4tSCe31VSPUvRbyqhn
 C6+qJwfq9DloM447Yl1MxqMA88c8t/SaXhvNLqhn7h2/vMI1eq9Mf6cw2QiGt+vVgnuq
 JxZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797418512; x=1798023312;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0bPyuQPCzJBxCR1N5eb+O1DD2CSr4sSv57kpcTI8AoI=;
 b=ant81PzBHUyZB1Sy6IIOS86YGzNEe9uX8wCqPioIB6/K2G6qJ+U9zqxPdZU2zm7RyF
 1WFUb0q5Zp9XFYLJr7yw1F8gZUBmAfEWCggZ5Kbh1sygiK4/7ITGBemIEoXuCZMQWXGh
 O7PrV2MUgdxk3OBiS2kVtiWRDJoEC3qEvH8LSYal18wJqiArKdNReNusIPYAXmwtdS7W
 vhyymC5Pm0OOCHfAonPFu/DFw4zhfFwj7IeqzAvHe3F5znOvSKk/0Rc0rsNIbiqEwsA9
 mWJWhPuRVFnXYUit1li9SGUKmCC8yaE3nMtTspMs4uhKSvleQl09/MzgiFD+AENcCKFP
 Zn2w==
X-Forwarded-Encrypted: i=1;
 AL+hErF92lb2+weXULRmmqymFP0FAZRLQ8XhdkNWHBbYeDY3uy63wBO5LOo0oS6pQ1UeGd/vJv35mARUGQ4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHz+Ovu8O888alHtCmU653tVRnh4odV28E+wpDwrZ7JgsbndKsB
 m3ONkFMDzyyioCvb+7HGStpcIiKauwv3vF1VJK4lFwHri9vGttDgIjbWMz/4zSZX+zWm4qlEspo
 4HJsatMVPk0hNlq/CdJUd7lcuEBQ2D+BhM2O5DI4r
X-Gm-Gg: AZFdTZfvIsuzdWZbllOE7RlLxBpLhd88cVl1RitVWh7uv+snU7Ha9sxFeeh8VTRvJl2
 ApgX5CoZUSubQpdtb4eakybAemNcw75+m25le1LfpDKWglaEQNvSHLosHl1nZX+tAr0ROpCT/HK
 A9RVfnaUR5Xw7JX00xeTHru1svMgVmBofInSDIsfWyV6J/QFh+bFWOUbXhqQBrkwAo1UeuHGnkE
 CBrIlemjrcjKJ5x9Pvx2X39M3YqMjAzWVOz1IKENdrGgXdU8BgOve8tNnMTwP8Y2ik7Kl98T8oR
 Z9+49c4QMNpz4a+Bh7xG4MivSsz/PnOCoa4KNOd82r0dJrhrmCGAgl41vTPNPeIO7WRmQDisfg2
 UmCvU58/kxPrV46l4MJdL4xKv56rStkAV7jkhr6SdjDSpYf5SnqmI+Qvik24OBZUKBEeP5Dus/p
 6kVF9P3VBW4Kip2SkgZsPecIHY7tMdPa2iHBEtw56XYvIKdxss8ASOEyQZ0BdfJaQqRxf/miCEm
 WouZLvFKnqcTa+mdZC9cjMZDw==
X-Received: by 2002:a05:6402:4593:b0:6b7:8ace:4be0 with SMTP id
 4fb4d7f45d1cf-6c931ea96demr1675245a12.15.1797418511900; Wed, 16 Dec 2026
 02:55:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
 <ayFwANyYfKsZjL6X@houat> <a9f7a0ba-b1b4-450f-8001-205a3259751f@mailbox.org>
 <ayJXwuBhgGSQHWFi@houat>
In-Reply-To: <ayJXwuBhgGSQHWFi@houat>
From: =?UTF-8?Q?Andr=C3=A9_Jerleke_=2D_NaDox?= <andre@nadox.se>
Date: Wed, 16 Dec 2026 11:54:52 +0100
X-Gm-Features: Aa3M54pZXUfigTKSwu4hBDxVt7UIT82MTlUGWW7F9NUjhhUdCSNxFYqFkiV4Fck
Message-ID: <CAMN5SjZaOADhdiqU7CiB1vCEODOdywW72_Taw9RLNGH=ydgw2g@mail.gmail.com>
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
To: mripard@kernel.org, michel.daenzer@mailbox.org, 
 ville.syrjala@linux.intel.com
Cc: nicolas.frattaroli@collabora.com, harry.wentland@amd.com, 
 maarten.lankhorst@linux.intel.com, tzimmermann@suse.de, airlied@gmail.com, 
 simona@ffwll.ch, dri-devel@lists.freedesktop.org, 
 intel-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: multipart/alternative; boundary="000000000000ea36a00662be1b7a"
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000ea36a00662be1b7a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:23:54AM +0100, Maxime Ripard wrote:
> Generally speaking, it would make sense to me, but the actual output_bpc
> being picked by a driver is not tracked anywhere generic so we can't
> check it at the framework level. We need to call into the drivers to
> tell.

Thanks all. Then I'll follow Ville's suggestion for v2: the helper
stops looking at max_requested_bpc, and each driver that exposes
"max bpc" checks it in its connector .atomic_check(). It has to be the
connector check, so that the encoder and bridge checks that run later
in drm_atomic_helper_check_modeset() still see the flag. The drivers
that attach the property:

- i915/xe: add it to intel_digital_connector_atomic_check(), next to
"Broadcast RGB" and the others. That covers DP, HDMI and DP MST.
pipe_bpp and the DSC config are in the fastset compare, so it only
does a modeset if the result really changes.
- amdgpu: set mode_changed in amdgpu_dm_connector_atomic_check() and
in dm_dp_mst_atomic_check() for the MST connectors. I was wrong
about amdgpu in v1 (Sashiko caught it): dm_update_crtc_state()
removes the stream in the disable pass, so mode_changed still
gives a full modeset there, as today.
- dw-hdmi: set mode_changed in dw_hdmi_connector_atomic_check(); it
reads max_requested_bpc when it picks the bus format.
- vc4 and drm_bridge_connector with an HDMI bridge: no change, they
call drm_atomic_helper_connector_hdmi_check(), which sets
mode_changed if the output bpc changes. sun4i and meson only allow
8, so the value can't change.

link_status stays in the helper, as Ville said. "color format" has the
same pattern, but I'd leave it out of this series.

One thing I'm not sure about. Sashiko pointed out that on i915 DP MST,
mst_connector_atomic_topology_check() pulls in the other streams'
CRTCs as soon as a modeset may be needed. If the fastset check then
clears mode_changed on all of them, a commit without
DRM_MODE_ATOMIC_ALLOW_MODESET hits the "adding CRTC not allowed
without modesets" WARN in drm_atomic_check_only(). As far as I can
tell, "Broadcast RGB" on an MST connector can already do that today,
so v2 would add "max bpc" to an existing case rather than create a new
one. Ville, is that acceptable, or should the MST code only pull in
the other streams when the link bandwidth really changes?

Nicolas, your "min bpc" series adds min_requested_bpc to the same
place in drm_atomic_helper_check_modeset(). If this goes in, "min bpc"
would be checked by the drivers too. Which series should go first?

Ville, do you want the connectors_changed -> routing_changed rename
as part of this, or as a separate series later? I'd rather keep this
one small.

Andr=C3=A9

--000000000000ea36a00662be1b7a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div><div dir=3D"auto">On Wed, Dec 16, 20=
26 at 10:23:54AM +0100, Maxime Ripard wrote:<br>&gt; Generally speaking, it=
 would make sense to me, but the actual output_bpc<br>&gt; being picked by =
a driver is not tracked anywhere generic so we can&#39;t<br>&gt; check it a=
t the framework level. We need to call into the drivers to<br>&gt; tell.<br=
><br>Thanks all. Then I&#39;ll follow Ville&#39;s suggestion for v2: the he=
lper<br>stops looking at max_requested_bpc, and each driver that exposes<br=
>&quot;max bpc&quot; checks it in its connector .atomic_check(). It has to =
be the<br>connector check, so that the encoder and bridge checks that run l=
ater<br>in drm_atomic_helper_check_modeset() still see the flag. The driver=
s<br>that attach the property:<br><br>  - i915/xe: add it to intel_digital_=
connector_atomic_check(), next to<br>    &quot;Broadcast RGB&quot; and the =
others. That covers DP, HDMI and DP MST.<br>    pipe_bpp and the DSC config=
 are in the fastset compare, so it only<br>    does a modeset if the result=
 really changes.<br>  - amdgpu: set mode_changed in amdgpu_dm_connector_ato=
mic_check() and<br>    in dm_dp_mst_atomic_check() for the MST connectors. =
I was wrong<br>    about amdgpu in v1 (Sashiko caught it): dm_update_crtc_s=
tate()<br>    removes the stream in the disable pass, so mode_changed still=
<br>    gives a full modeset there, as today.<br>  - dw-hdmi: set mode_chan=
ged in dw_hdmi_connector_atomic_check(); it<br>    reads max_requested_bpc =
when it picks the bus format.<br>  - vc4 and drm_bridge_connector with an H=
DMI bridge: no change, they<br>    call drm_atomic_helper_connector_hdmi_ch=
eck(), which sets<br>    mode_changed if the output bpc changes. sun4i and =
meson only allow<br>    8, so the value can&#39;t change.<br><br>link_statu=
s stays in the helper, as Ville said. &quot;color format&quot; has the<br>s=
ame pattern, but I&#39;d leave it out of this series.<br><br>One thing I&#3=
9;m not sure about. Sashiko pointed out that on i915 DP MST,<br>mst_connect=
or_atomic_topology_check() pulls in the other streams&#39;<br>CRTCs as soon=
 as a modeset may be needed. If the fastset check then<br>clears mode_chang=
ed on all of them, a commit without<br>DRM_MODE_ATOMIC_ALLOW_MODESET hits t=
he &quot;adding CRTC not allowed<br>without modesets&quot; WARN in drm_atom=
ic_check_only(). As far as I can<br>tell, &quot;Broadcast RGB&quot; on an M=
ST connector can already do that today,<br>so v2 would add &quot;max bpc&qu=
ot; to an existing case rather than create a new<br>one. Ville, is that acc=
eptable, or should the MST code only pull in<br>the other streams when the =
link bandwidth really changes?<br><br>Nicolas, your &quot;min bpc&quot; ser=
ies adds min_requested_bpc to the same<br>place in drm_atomic_helper_check_=
modeset(). If this goes in, &quot;min bpc&quot;<br>would be checked by the =
drivers too. Which series should go first?<br><br>Ville, do you want the co=
nnectors_changed -&gt; routing_changed rename<br>as part of this, or as a s=
eparate series later? I&#39;d rather keep this<br>one small.<br><br>Andr=C3=
=A9</div></div></div>
</div>

--000000000000ea36a00662be1b7a--
