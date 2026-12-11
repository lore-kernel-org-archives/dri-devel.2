Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EFCD606A335
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UB44lwxP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3E6E10E1E8;
	Fri, 11 Dec 2026 07:06:47 +0000 (UTC)
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com
 [209.85.218.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7FE2E10E1E8
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 07:06:40 +0000 (UTC)
Received: by mail-ej1-f54.google.com with SMTP id
 a640c23a62f3a-c526cd606f0so91707466b.3
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796972799; x=1797577599; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=nripF9Tb0+pypnyqNcaw6xuG28eYVBkuLsbOp0WIJVw=;
 b=UB44lwxPKqPwc19YhJFXNbxn6bH1kBp/xpzMjOwsp5YIPM6bq7G5uPQ9m7gseAX7nj
 i6Rw2EWudnLIUYklOJPj4DKvFiQwUlX9f441agi4mLYErlCej9jHHRJIjGhOhJOrRBkW
 B5QPYTIYX4GoK9s6w8VX10ie5wffSNYwpEg/cO+IZJh4/C6LWKY4vIh4JffR5JK9M6h4
 gdNfCCHv8dDiw5vpbWxcZue0y3+EAiE61w1/1v8HIIR/mmB4ukvv3K41WYqbjtN9j6tQ
 PP5Nl1ee46ZvW79gqUbFlheX3TIb2fBOLCjDlKV0d69uNUG+g8eriazxryRulX2jZPrY
 9qFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796972799; x=1797577599;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nripF9Tb0+pypnyqNcaw6xuG28eYVBkuLsbOp0WIJVw=;
 b=RWnQyYnBaHFou0u49t1h8NTqedZQ+H2lQYApeTFOCHMPtKX0OtGVBQZ/HbuEypfbnX
 K8eIwwpOfnPrAeMJJbwETwG3403Ouatpr37Vn38KP5esAyh8zFDTfPfFoWH+uxwqSQTM
 T1UieJ/pREzcJnXqZIIHq2lE/oGCbsX8Tj0pIbg2cZZSn23Q62UClwIcYgfx8UebdNS7
 q0rhupoI6A2vffZk77bP+E7VmTpzHqtXamBu7AECVBfzRKPVMfKnfvCvkHbY5R+mbUg+
 V2WIlzi66ePExtFB4ciFAuLOlk5TddOqcttksUp9rzH6wOeVD0RZEc6pshLpscKap1Y3
 iLyg==
X-Gm-Message-State: AB4q+uEspFfo1FpkGsDuM8MmQiEwxjKQuJj7au55KNkuImyYycWhOEUJ
 /zvOy58puniP2fms7OXf4wkORAL/q0sst51HaPgmJbwMj1XSeL8u0wz6
X-Gm-Gg: AZFdTZes4iK4JNXLc5YVkh5uo55S2rdv1G/RINKTUUnWBmvQldrQ1yn73EWKaDHbiiw
 WMJo9z0Sfvk+XwGojGVQJv0bNeGK93Bwuh5gtE7ccznGZ+icoX8YYscBneBnZIfUhdyKYQ9o+Vi
 SYati0z5IJtEMj4V0wAEa9yfRx77B/d2qSnyZeXmv40gKEJ6fdwVhy23sNX8StsX2zKnzA337PZ
 oKscvdrc58RoToMOKHZxMaKfhq1QQlnXaCLE4YjscArwlYcOrNsAmcFJmVKtVLBkO8WJItrJkA/
 qWHRL/admBxWxUeRTSMNhIAukKiOwdnoqjLQt3/GhwW1Hv+qp0LcAXdEuyNeENFOGKwVeC8Aopi
 hgR+lUxPur+MKSi9kT9mbt3gtweo2edx/7Wh3iAjIO8KYqfIFK/fa3DhbhSyYoLfFLcGDsd5xuj
 tCdN7p45dmNWtnWQ8qlZrJW1HvnhpHX64sPUidz8cqHJxtK7+fgDBfwgHVRuI8ubew/p9eJ7Lce
 bF0Q+foEea7FCyVHtdbohqsp8xz/P9ILiNRBLN/kYV3Ek6JTDoiZ2Mh4s0EWnfdKfegxXY7A2Q9
 CRIDADv5ywV+uKr6FP6xqlYtJdkvT3YHdhiQl7PMCzp/y2KdEYqy9JTIuPxRMLobsRHIu2y4o7x
 GTMjnQeKsxukJSk8OU9myHWuQTnORYpKQcR8uLDie74jveymBwEg=
X-Received: by 2002:a17:907:3d51:b0:c55:a853:5d98 with SMTP id
 a640c23a62f3a-c55d10ad382mr96901166b.10.1796972798081; 
 Thu, 10 Dec 2026 23:06:38 -0800 (PST)
Received: from ehlo.thunderbird.net ([178.137.180.187])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0985390sm49591266b.42.2026.12.10.23.06.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 23:06:37 -0800 (PST)
Date: Fri, 11 Dec 2026 09:06:34 +0200
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mikko Perttunen <mperttunen@nvidia.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, devicetree@vger.kernel.org
CC: dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v10_09/12=5D_drm/tegra=3A_Convert_to_u?=
 =?US-ASCII?Q?se_atomic_versions_of_drm=5Fencoder=5Fhelper=5Ffuncs?=
User-Agent: K-9 Mail for Android
In-Reply-To: <JNEgvVSgTkqca7_ZOv4RrQ@nvidia.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
 <20261208124141.181932-10-clamor95@gmail.com>
 <JNEgvVSgTkqca7_ZOv4RrQ@nvidia.com>
Message-ID: <C2A82BB0-B25A-4F81-B195-F981582C53DF@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

11 =D0=B3=D1=80=D1=83=D0=B4=D0=BD=D1=8F 2026=E2=80=AF=D1=80=2E 08:27:03 GMT=
+02:00, Mikko Perttunen <mperttunen@nvidia=2Ecom> =D0=BF=D0=B8=D1=88=D0=B5:
>On Tuesday, December 8, 2026 9:41=E2=80=AFPM Svyatoslav Ryhel wrote:
>> Switch to using the atomic versions of the enable() and disable()
>> operations=2E
>>=20
>> This is required for RGB to acquire the next bridge state via atomic st=
ate
>> access, which is not possible with the non-atomic functions=2E DSI, HDM=
I,
>> and SOR are also converted for consistency=2E
>>=20
>> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail=2Ecom>
>> ---
>>  drivers/gpu/drm/tegra/dsi=2Ec  | 55 +++++++++++++++++++++++---------
>>  drivers/gpu/drm/tegra/hdmi=2Ec | 31 ++++++++++++++----
>>  drivers/gpu/drm/tegra/rgb=2Ec  | 23 +++++++++----
>>  drivers/gpu/drm/tegra/sor=2Ec  | 62 ++++++++++++++++++++++++++--------=
--
>>  4 files changed, 127 insertions(+), 44 deletions(-)
>>=20
>> diff --git a/drivers/gpu/drm/tegra/dsi=2Ec b/drivers/gpu/drm/tegra/dsi=
=2Ec
>> index 6d6adc485e51e=2E=2E7189180307014 100644
>> --- a/drivers/gpu/drm/tegra/dsi=2Ec
>> +++ b/drivers/gpu/drm/tegra/dsi=2Ec
>> @@ -108,9 +108,16 @@ static inline struct tegra_dsi *to_dsi(struct tegr=
a_output *output)
>>  	return container_of(output, struct tegra_dsi, output);
>>  }
>> =20
>> -static struct tegra_dsi_state *tegra_dsi_get_state(struct tegra_dsi *d=
si)
>> +static struct tegra_dsi_state *
>> +tegra_dsi_get_state(struct tegra_dsi *dsi, struct drm_atomic_commit *s=
tate)
>>  {
>> -	return to_dsi_state(dsi->output=2Econnector=2Estate);
>> +	struct drm_connector_state *conn_state;
>> +
>> +	conn_state =3D drm_atomic_get_new_connector_state(state, &dsi->output=
=2Econnector);
>> +	if (!conn_state)
>> +		return NULL;
>> +
>> +	return to_dsi_state(conn_state);
>>  }
>
>tegra_dsi_get_state can be removed, tegra_dsi_encoder_enable already has=
=20
>conn_state so it can just call to_dsi_state(conn_state) to get the=20
>struct tegra_dsi_state *=2E
>
>> =20
>>  static inline u32 tegra_dsi_readl(struct tegra_dsi *dsi, unsigned int =
offset)
>> @@ -486,7 +493,8 @@ static unsigned int tegra_dsi_get_lanes(struct tegr=
a_dsi *dsi)
>>  }
>> =20
>>  static void tegra_dsi_configure(struct tegra_dsi *dsi, unsigned int pi=
pe,
>> -				const struct drm_display_mode *mode)
>> +				const struct drm_display_mode *mode,
>> +				struct drm_atomic_commit *comm_state)
>
>This can just take a struct tegra_dsi_state * instead of comm_state and=
=20
>then converting it=2E
>
>>  {
>>  	unsigned int hact, hsw, hbp, hfp, i, mul, div;
>>  	struct tegra_dsi_state *state;
>> @@ -495,9 +503,9 @@ static void tegra_dsi_configure(struct tegra_dsi *d=
si, unsigned int pipe,
>> =20
>>  	/* XXX: pass in state into this function? */
>
>This comment can then be removed
>
>>  	if (dsi->master)
>> -		state =3D tegra_dsi_get_state(dsi->master);
>> +		state =3D tegra_dsi_get_state(dsi->master, comm_state);
>>  	else
>> -		state =3D tegra_dsi_get_state(dsi);
>> +		state =3D tegra_dsi_get_state(dsi, comm_state);
>
>This code is currently explicitly fetching the master's DSI state if=20
>we're configuring the slave (which happens recursively by this function=
=20
>calling itself below)=2E Therefore if we pass in the struct=20
>tegra_dsi_state * directly to this function, we can just get rid of this=
=20
>if-else and use the passed-in state=2E
>

Oh, you are right=2E Tbh this place was a bit obscure to me, thank you for=
 clarification=2E However, if case this is the only place which should be a=
djusted and it does not cause functional regresions, may I submit it as a f=
ollowup?=20

>> =20
>>  	mul =3D state->mul;
>>  	div =3D state->div;
>> @@ -620,7 +628,7 @@ static void tegra_dsi_configure(struct tegra_dsi *d=
si, unsigned int pipe,
>>  	tegra_dsi_writel(dsi, value, DSI_SOL_DELAY);
>> =20
>>  	if (dsi->slave) {
>> -		tegra_dsi_configure(dsi->slave, pipe, mode);
>> +		tegra_dsi_configure(dsi->slave, pipe, mode, comm_state);
>> =20
>>  		/*
>>  		 * TODO: Support modes other than symmetrical left-right
>> @@ -855,14 +863,21 @@ static void tegra_dsi_unprepare(struct tegra_dsi =
*dsi)
>>  		dev_err(dsi->dev, "failed to suspend: %d\n", err);
>>  }
>> =20
>> -static void tegra_dsi_encoder_disable(struct drm_encoder *encoder)
>> +static void tegra_dsi_encoder_disable(struct drm_encoder *encoder,
>> +				      struct drm_atomic_commit *comm_state)
>>  {
>>  	struct tegra_output *output =3D encoder_to_output(encoder);
>> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>>  	struct tegra_dsi *dsi =3D to_dsi(output);
>> +	struct drm_connector_state *conn_state;
>> +	struct drm_connector *connector;
>> +	struct tegra_dc *dc;
>>  	u32 value;
>>  	int err;
>> =20
>> +	connector =3D drm_atomic_get_old_connector_for_encoder(comm_state, en=
coder);
>> +	conn_state =3D drm_atomic_get_old_connector_state(comm_state, connect=
or);
>> +	dc =3D to_tegra_dc(conn_state->crtc);
>> +
>>  	if (output->panel)
>>  		drm_panel_disable(output->panel);
>> =20
>> @@ -919,16 +934,26 @@ static int tegra_dsi_prepare(struct tegra_dsi *ds=
i)
>>  	return 0;
>>  }
>> =20
>> -static void tegra_dsi_encoder_enable(struct drm_encoder *encoder)
>> +static void tegra_dsi_encoder_enable(struct drm_encoder *encoder,
>> +				     struct drm_atomic_commit *comm_state)
>>  {
>> -	struct drm_display_mode *mode =3D &encoder->crtc->state->adjusted_mod=
e;
>>  	struct tegra_output *output =3D encoder_to_output(encoder);
>> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>>  	struct tegra_dsi *dsi =3D to_dsi(output);
>> +	struct drm_connector_state *conn_state;
>> +	struct drm_crtc_state *crtc_state;
>> +	struct drm_connector *connector;
>>  	struct tegra_dsi_state *state;
>> +	struct drm_display_mode *mode;
>> +	struct tegra_dc *dc;
>>  	u32 value;
>>  	int err;
>> =20
>> +	connector =3D drm_atomic_get_new_connector_for_encoder(comm_state, en=
coder);
>> +	conn_state =3D drm_atomic_get_new_connector_state(comm_state, connect=
or);
>> +	crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_state->=
crtc);
>> +	dc =3D to_tegra_dc(conn_state->crtc);
>> +	mode =3D &crtc_state->adjusted_mode;
>> +
>>  	err =3D tegra_dsi_prepare(dsi);
>>  	if (err < 0) {
>>  		dev_err(dsi->dev, "failed to prepare: %d\n", err);
>> @@ -944,7 +969,7 @@ static void tegra_dsi_encoder_enable(struct drm_enc=
oder *encoder)
>>  	if (value & DSI_POWER_CONTROL_ENABLE)
>>  		tegra_dsi_disable(dsi);
>> =20
>> -	state =3D tegra_dsi_get_state(dsi);
>> +	state =3D tegra_dsi_get_state(dsi, comm_state);
>> =20
>>  	tegra_dsi_set_timeout(dsi, state->bclk, state->vrefresh);
>> =20
>> @@ -957,7 +982,7 @@ static void tegra_dsi_encoder_enable(struct drm_enc=
oder *encoder)
>>  	if (output->panel)
>>  		drm_panel_prepare(output->panel);
>> =20
>> -	tegra_dsi_configure(dsi, dc->pipe, mode);
>> +	tegra_dsi_configure(dsi, dc->pipe, mode, comm_state);
>> =20
>>  	/* enable display controller */
>>  	value =3D tegra_dc_readl(dc, DC_DISP_DISP_WIN_OPTIONS);
>> @@ -1059,8 +1084,8 @@ static const struct drm_encoder_funcs tegra_dsi_e=
ncoder_funcs =3D {
>>  };
>> =20
>>  static const struct drm_encoder_helper_funcs tegra_dsi_encoder_helper_=
funcs =3D {
>> -	=2Edisable =3D tegra_dsi_encoder_disable,
>> -	=2Eenable =3D tegra_dsi_encoder_enable,
>> +	=2Eatomic_disable =3D tegra_dsi_encoder_disable,
>> +	=2Eatomic_enable =3D tegra_dsi_encoder_enable,
>>  	=2Eatomic_check =3D tegra_dsi_encoder_atomic_check,
>>  };
>> =20
>> diff --git a/drivers/gpu/drm/tegra/hdmi=2Ec b/drivers/gpu/drm/tegra/hdm=
i=2Ec
>> index e8c4347f09e69=2E=2E51f387c7efabd 100644
>> --- a/drivers/gpu/drm/tegra/hdmi=2Ec
>> +++ b/drivers/gpu/drm/tegra/hdmi=2Ec
>> @@ -1166,14 +1166,21 @@ tegra_hdmi_connector_helper_funcs =3D {
>>  	=2Emode_valid =3D tegra_hdmi_connector_mode_valid,
>>  };
>> =20
>> -static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder)
>> +static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder,
>> +				       struct drm_atomic_commit *comm_state)
>>  {
>>  	struct tegra_output *output =3D encoder_to_output(encoder);
>> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>>  	struct tegra_hdmi *hdmi =3D to_hdmi(output);
>> +	struct drm_connector_state *conn_state;
>> +	struct drm_connector *connector;
>> +	struct tegra_dc *dc;
>>  	u32 value;
>>  	int err;
>> =20
>> +	connector =3D drm_atomic_get_old_connector_for_encoder(comm_state, en=
coder);
>> +	conn_state =3D drm_atomic_get_old_connector_state(comm_state, connect=
or);
>> +	dc =3D to_tegra_dc(conn_state->crtc);
>> +
>>  	tegra_hdmi_audio_lock(hdmi);
>> =20
>>  	/*
>> @@ -1209,18 +1216,28 @@ static void tegra_hdmi_encoder_disable(struct d=
rm_encoder *encoder)
>>  		dev_err(hdmi->dev, "failed to suspend: %d\n", err);
>>  }
>> =20
>> -static void tegra_hdmi_encoder_enable(struct drm_encoder *encoder)
>> +static void tegra_hdmi_encoder_enable(struct drm_encoder *encoder,
>> +				      struct drm_atomic_commit *comm_state)
>>  {
>> -	struct drm_display_mode *mode =3D &encoder->crtc->state->adjusted_mod=
e;
>>  	unsigned int h_sync_width, h_front_porch, h_back_porch, i, rekey;
>>  	struct tegra_output *output =3D encoder_to_output(encoder);
>> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>>  	struct tegra_hdmi *hdmi =3D to_hdmi(output);
>> +	struct drm_connector_state *conn_state;
>> +	struct drm_crtc_state *crtc_state;
>>  	unsigned int pulse_start, div82;
>> +	struct drm_connector *connector;
>> +	struct drm_display_mode *mode;
>> +	struct tegra_dc *dc;
>>  	int retries =3D 1000;
>>  	u32 value;
>>  	int err;
>> =20
>> +	connector =3D drm_atomic_get_new_connector_for_encoder(comm_state, en=
coder);
>> +	conn_state =3D drm_atomic_get_new_connector_state(comm_state, connect=
or);
>> +	crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_state->=
crtc);
>> +	dc =3D to_tegra_dc(conn_state->crtc);
>> +	mode =3D &crtc_state->adjusted_mode;
>> +
>>  	err =3D host1x_client_resume(&hdmi->client);
>>  	if (err < 0) {
>>  		dev_err(hdmi->dev, "failed to resume: %d\n", err);
>> @@ -1460,8 +1477,8 @@ tegra_hdmi_encoder_atomic_check(struct drm_encode=
r *encoder,
>>  }
>> =20
>>  static const struct drm_encoder_helper_funcs tegra_hdmi_encoder_helper=
_funcs =3D {
>> -	=2Edisable =3D tegra_hdmi_encoder_disable,
>> -	=2Eenable =3D tegra_hdmi_encoder_enable,
>> +	=2Eatomic_disable =3D tegra_hdmi_encoder_disable,
>> +	=2Eatomic_enable =3D tegra_hdmi_encoder_enable,
>>  	=2Eatomic_check =3D tegra_hdmi_encoder_atomic_check,
>>  };
>> =20
>> diff --git a/drivers/gpu/drm/tegra/rgb=2Ec b/drivers/gpu/drm/tegra/rgb=
=2Ec
>> index 227a178f761bd=2E=2Ed48d498068ac8 100644
>> --- a/drivers/gpu/drm/tegra/rgb=2Ec
>> +++ b/drivers/gpu/drm/tegra/rgb=2Ec
>> @@ -90,7 +90,8 @@ static void tegra_dc_write_regs(struct tegra_dc *dc,
>>  		tegra_dc_writel(dc, table[i]=2Evalue, table[i]=2Eoffset);
>>  }
>> =20
>> -static void tegra_rgb_encoder_disable(struct drm_encoder *encoder)
>> +static void tegra_rgb_encoder_disable(struct drm_encoder *encoder,
>> +				      struct drm_atomic_commit *state)
>>  {
>>  	struct tegra_output *output =3D encoder_to_output(encoder);
>>  	struct tegra_rgb *rgb =3D to_rgb(output);
>> @@ -99,12 +100,22 @@ static void tegra_rgb_encoder_disable(struct drm_e=
ncoder *encoder)
>>  	tegra_dc_commit(rgb->dc);
>>  }
>> =20
>> -static void tegra_rgb_encoder_enable(struct drm_encoder *encoder)
>> +static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
>> +				     struct drm_atomic_commit *state)
>>  {
>> -	struct drm_display_mode *mode =3D &encoder->crtc->state->adjusted_mod=
e;
>>  	struct tegra_output *output =3D encoder_to_output(encoder);
>>  	struct tegra_rgb *rgb =3D to_rgb(output);
>> -	u32 value;
>> +	struct drm_connector_state *conn_state;
>> +	struct drm_crtc_state *crtc_state;
>> +	struct drm_connector *connector;
>> +	struct drm_display_mode *mode;
>> +	u32 bus_flags, value;
>> +
>> +	/* Get mode flags */
>> +	connector =3D drm_atomic_get_new_connector_for_encoder(state, encoder=
);
>> +	conn_state =3D drm_atomic_get_new_connector_state(state, connector);
>> +	crtc_state =3D drm_atomic_get_new_crtc_state(state, conn_state->crtc)=
;
>> +	mode =3D &crtc_state->adjusted_mode;
>> =20
>>  	tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
>> =20
>> @@ -201,8 +212,8 @@ static const struct drm_encoder_funcs tegra_rgb_enc=
oder_funcs =3D {
>>  };
>> =20
>>  static const struct drm_encoder_helper_funcs tegra_rgb_encoder_helper_=
funcs =3D {
>> -	=2Edisable =3D tegra_rgb_encoder_disable,
>> -	=2Eenable =3D tegra_rgb_encoder_enable,
>> +	=2Eatomic_disable =3D tegra_rgb_encoder_disable,
>> +	=2Eatomic_enable =3D tegra_rgb_encoder_enable,
>>  	=2Eatomic_check =3D tegra_rgb_encoder_atomic_check,
>>  };
>> =20
>> diff --git a/drivers/gpu/drm/tegra/sor=2Ec b/drivers/gpu/drm/tegra/sor=
=2Ec
>> index ebac9068b670f=2E=2E8a4d5e30ea286 100644
>> --- a/drivers/gpu/drm/tegra/sor=2Ec
>> +++ b/drivers/gpu/drm/tegra/sor=2Ec
>> @@ -2203,14 +2203,21 @@ static void tegra_sor_hdmi_scdc_start(struct te=
gra_sor *sor)
>>  	}
>>  }
>> =20
>> -static void tegra_sor_hdmi_disable(struct drm_encoder *encoder)
>> +static void tegra_sor_hdmi_disable(struct drm_encoder *encoder,
>> +				   struct drm_atomic_commit *comm_state)
>>  {
>>  	struct tegra_output *output =3D encoder_to_output(encoder);
>> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>>  	struct tegra_sor *sor =3D to_sor(output);
>> +	struct drm_connector_state *conn_state;
>> +	struct drm_connector *connector;
>> +	struct tegra_dc *dc;
>>  	u32 value;
>>  	int err;
>> =20
>> +	connector =3D drm_atomic_get_old_connector_for_encoder(comm_state, en=
coder);
>> +	conn_state =3D drm_atomic_get_old_connector_state(comm_state, connect=
or);
>> +	dc =3D to_tegra_dc(conn_state->crtc);
>> +
>>  	tegra_sor_audio_unprepare(sor);
>>  	tegra_sor_hdmi_scdc_stop(sor);
>> =20
>> @@ -2244,22 +2251,30 @@ static void tegra_sor_hdmi_disable(struct drm_e=
ncoder *encoder)
>>  	host1x_client_suspend(&sor->client);
>>  }
>> =20
>> -static void tegra_sor_hdmi_enable(struct drm_encoder *encoder)
>> +static void tegra_sor_hdmi_enable(struct drm_encoder *encoder,
>> +				  struct drm_atomic_commit *comm_state)
>>  {
>>  	struct tegra_output *output =3D encoder_to_output(encoder);
>>  	unsigned int h_ref_to_sync =3D 1, pulse_start, max_ac;
>> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>>  	struct tegra_sor_hdmi_settings *settings;
>> +	struct drm_connector_state *conn_state;
>>  	struct tegra_sor *sor =3D to_sor(output);
>> +	struct drm_crtc_state *crtc_state;
>> +	struct drm_connector *connector;
>>  	struct tegra_sor_state *state;
>>  	struct drm_display_mode *mode;
>> +	struct tegra_dc *dc;
>>  	unsigned long rate, pclk;
>>  	unsigned int div, i;
>>  	u32 value;
>>  	int err;
>> =20
>> -	state =3D to_sor_state(output->connector=2Estate);
>> -	mode =3D &encoder->crtc->state->adjusted_mode;
>> +	connector =3D drm_atomic_get_new_connector_for_encoder(comm_state, en=
coder);
>> +	conn_state =3D drm_atomic_get_new_connector_state(comm_state, connect=
or);
>> +	crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_state->=
crtc);
>> +	dc =3D to_tegra_dc(conn_state->crtc);
>> +	state =3D to_sor_state(conn_state);
>> +	mode =3D &crtc_state->adjusted_mode;
>>  	pclk =3D mode->clock * 1000;
>> =20
>>  	err =3D host1x_client_resume(&sor->client);
>> @@ -2657,19 +2672,26 @@ static void tegra_sor_hdmi_enable(struct drm_en=
coder *encoder)
>>  }
>> =20
>>  static const struct drm_encoder_helper_funcs tegra_sor_hdmi_helpers =
=3D {
>> -	=2Edisable =3D tegra_sor_hdmi_disable,
>> -	=2Eenable =3D tegra_sor_hdmi_enable,
>> +	=2Eatomic_disable =3D tegra_sor_hdmi_disable,
>> +	=2Eatomic_enable =3D tegra_sor_hdmi_enable,
>>  	=2Eatomic_check =3D tegra_sor_encoder_atomic_check,
>>  };
>> =20
>> -static void tegra_sor_dp_disable(struct drm_encoder *encoder)
>> +static void tegra_sor_dp_disable(struct drm_encoder *encoder,
>> +				 struct drm_atomic_commit *comm_state)
>>  {
>>  	struct tegra_output *output =3D encoder_to_output(encoder);
>> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>>  	struct tegra_sor *sor =3D to_sor(output);
>> +	struct drm_connector_state *conn_state;
>> +	struct drm_connector *connector;
>> +	struct tegra_dc *dc;
>>  	u32 value;
>>  	int err;
>> =20
>> +	connector =3D drm_atomic_get_old_connector_for_encoder(comm_state, en=
coder);
>> +	conn_state =3D drm_atomic_get_old_connector_state(comm_state, connect=
or);
>> +	dc =3D to_tegra_dc(conn_state->crtc);
>> +
>>  	if (output->panel)
>>  		drm_panel_disable(output->panel);
>> =20
>> @@ -2726,21 +2748,29 @@ static void tegra_sor_dp_disable(struct drm_enc=
oder *encoder)
>>  	host1x_client_suspend(&sor->client);
>>  }
>> =20
>> -static void tegra_sor_dp_enable(struct drm_encoder *encoder)
>> +static void tegra_sor_dp_enable(struct drm_encoder *encoder,
>> +				struct drm_atomic_commit *comm_state)
>>  {
>>  	struct tegra_output *output =3D encoder_to_output(encoder);
>> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>>  	struct tegra_sor *sor =3D to_sor(output);
>> +	struct drm_connector_state *conn_state;
>> +	struct drm_crtc_state *crtc_state;
>> +	struct drm_connector *connector;
>>  	struct tegra_sor_config config;
>>  	struct tegra_sor_state *state;
>>  	struct drm_display_mode *mode;
>>  	struct drm_display_info *info;
>> +	struct tegra_dc *dc;
>>  	unsigned int i;
>>  	u32 value;
>>  	int err;
>> =20
>> -	state =3D to_sor_state(output->connector=2Estate);
>> -	mode =3D &encoder->crtc->state->adjusted_mode;
>> +	connector =3D drm_atomic_get_new_connector_for_encoder(comm_state, en=
coder);
>> +	conn_state =3D drm_atomic_get_new_connector_state(comm_state, connect=
or);
>> +	crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_state->=
crtc);
>> +	dc =3D to_tegra_dc(conn_state->crtc);
>> +	state =3D to_sor_state(conn_state);
>> +	mode =3D &crtc_state->adjusted_mode;
>>  	info =3D &output->connector=2Edisplay_info;
>> =20
>>  	err =3D host1x_client_resume(&sor->client);
>> @@ -2961,8 +2991,8 @@ static void tegra_sor_dp_enable(struct drm_encode=
r *encoder)
>>  }
>> =20
>>  static const struct drm_encoder_helper_funcs tegra_sor_dp_helpers =3D =
{
>> -	=2Edisable =3D tegra_sor_dp_disable,
>> -	=2Eenable =3D tegra_sor_dp_enable,
>> +	=2Eatomic_disable =3D tegra_sor_dp_disable,
>> +	=2Eatomic_enable =3D tegra_sor_dp_enable,
>>  	=2Eatomic_check =3D tegra_sor_encoder_atomic_check,
>>  };
>> =20
>> --=20
>> 2=2E53=2E0
>>=20
>>=20
>
>
>
>

