Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B0C5606A327
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 01:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvlyjPbf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E9E210E8E3;
	Mon, 30 Nov 2026 01:24:04 +0000 (UTC)
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com
 [209.85.208.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79C0910ED45
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 01:23:57 +0000 (UTC)
Received: by mail-lj1-f176.google.com with SMTP id
 38308e7fff4ca-3adfcafaabbso94885071fa.3
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 17:23:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796001835; cv=none;
 d=google.com; s=arc-20260327;
 b=lr5+skG1T8NLscHoqNIBDm1lFFt0TREjAe5SgcKesAVHdPrs7/jR2hIF9pJu8hKU+6
 wErrVimFbZ9b3DzaDLV+QPTZG0ojVzO7W/GWpcRfo8MDUm80jX9y5jiFevJSJt/tLcTz
 UpqlNNMITAvHzs3CfpFwBk9dYn3WKRnYxknkkMal9Xw3EsusWD7yCd3D29A9bgffKal3
 pIF+8bYSh5Bf17Mr1znfQZ8RPpcC4h1gtPNQYTAOhUS/J+7wcjGTV2DpUUtQ4EXJfRt4
 AIF5+QecIuM3cZ8cDIJhHlUKjy71IgKaVWbCEFNWXvTVQtdl5+4z7pxJVxyw2S6lI3mI
 YXUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=hIhahw+B+xcrHclWGex0lHAw9Wtwu1Nt0m3rW1fvJ7U=;
 fh=SrV5aVCItrI++Y/HEm48YW3grXYCnCusGUQQBK20VwE=;
 b=IpMwxtt35T5z5wL83/nq5k9zCRAjfufZsOoGX2e5OYa722AmhyGXeKzYFtHQ1TyOup
 7R/R4layFU8HzraoYS2pyMs1hlqgVcOgVEXufysIQn6yxzS6m0b5lWCnjMpTrtFNLSoR
 maducbYMcRvsHJogeo++VSfYZzjhlzlflFFusaUXFY9edsWZCkoSylixNEVMo+x8FGOT
 vvoIeCZEQjrHaZX8sA2CYuaeG7iUtghWZX7SKnPf7fumQKZ0qEiSRqtzk91RD/1KyQwx
 FQVsCoTsLQIYbkomBchZa/qstfwaG2kvl++sJWb0Ilk1F1eSvPUqj/PCvGqwLev2IIMS
 u6bA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796001835; x=1796606635; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hIhahw+B+xcrHclWGex0lHAw9Wtwu1Nt0m3rW1fvJ7U=;
 b=pvlyjPbfzlsTxpDZjCrNK9gY5oIIcXwluA5Aafd/hH6WbcEmYyd75Hc62N7CyvTREy
 q3xfho560qumtpLlwDSNpAi1wq3DHk5IFMaj+mY9uv3EQC/Or8yFAT+9BQScoFHF4g1M
 8YuzLSO8CwnF9VjP7WYKTMTU56LbI/X55Pew5bCesRMZKKO2j9I7uSbriTUx35XOU6Sd
 a5/rqZhPxSO8t/dZvmlTUjkq7v+nBy4zPUuKVR2LRNMs6c06mFLAlgPDE8OqIoFI7JMR
 O2Nte+6Ort8Fuh/WHAagzd4y0hUHwaBsAfobvwwqRZGMIunGQU/eTqhk0/bNYp7fVd4I
 1I+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796001835; x=1796606635;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hIhahw+B+xcrHclWGex0lHAw9Wtwu1Nt0m3rW1fvJ7U=;
 b=hWyTMD6SOSuXuyAJLo9tvxAfEMLHzxemq+XgsM5/Bj9P3opCwAW9ZQHk8SlrzOqcT7
 n0nqJTMMS5F640cEZbtL9OwoH7/BRmzLzesCotCCoUaX7gMrK4ecPVX+kG+o+odo/Gfh
 KexlTxwxWnTm04GYDI+kVKk6SbLDqUt5ZGNtGvBVz3s/Cxe4kbVciCghRE87IFELjKPy
 xFgGcw7EiP7Hz9AGOsYT+ZvANmuzkiSPvavNzDEu7xcK5B1am0KKDfKH7+YttpqfWiKo
 WIM4O/GmCG4ALSF01LOZelfhvdZrit/h0cpicpmnPx1hFQoFzjz6EWHe0HTVcdjamDqO
 z6GQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGmRChGpE24CDM3J7GEk/2UAL94wKCZ0uogTcx+W3b45qxV9HKOIW9LC5JWJvjJYebg0efInDQaHT8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/xP8QNJ5dQ9aTAYRoKKuwK0JX3SVH21JGY1tiXyL8rYXNXsTBV
 EAc9lPCsyn6WL+Id2t+fENdDRFtLkrYPzdWzF5geMzCz21igYBf151ic53dRwHzGE8T7xkZfbnx
 FMDhzM4Fu/H4tNi9K7FAT9ToBabJ85ZE=
X-Gm-Gg: AZFdTZfOVblkPG14Io21yGvYrg++PgocGZFICH2GlPSHeFXaziTUmow4SgwjtiaKDc8
 46jiN+U3tS9VcJp52+TTffbktr6mPdYeTbQij3X5WRrodA/dLuk/TAUQ8IGal7skFjhztVPLtZ0
 huHEXtdYvDZK6e5o7a70gFhU5pO9SQxd5ft4KukQ5tYbtCY2BFUAmlZS5ndytRfP/XrtbhWDPqq
 8vmCYAKf+0AWiPAHbO061zENfDsPacS7PNG1Sq3dk56ZiNKI/0U5Z2sO1a2qC2UyZOkI7dd42b3
 UHD+iMik+a41l6xuo9p2RuEY26Xg5IRGc7+r6XqU7WUQQQX13+FnpGTPmggW1qLmsfGBT5HLKkD
 jZRBkgyir3fgdL+rJp9QiZLzxOAAnIZFL3PpodQPz6gvNcoMFLAPG3bX/YGO1A1ygP7yEomjeNx
 SaNMtFjpI7xfLqEe1H3Z8em7uJ
X-Received: by 2002:a05:651c:1604:b0:3a9:bb20:27ca with SMTP id
 38308e7fff4ca-3ae7fa71a20mr98581791fa.27.1796001835039; Sun, 29 Nov 2026
 17:23:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260727-icna35xx-pps-v1-1-691d79d13ee4@gmail.com>
 <36c73363-faa0-458b-92f3-31096ebc6139@linaro.org>
 <CALHNRZ9CJAY3cfVqcujG+LW91DXQe4UDdXMp=r3+fBMDB3rS4w@mail.gmail.com>
In-Reply-To: <CALHNRZ9CJAY3cfVqcujG+LW91DXQe4UDdXMp=r3+fBMDB3rS4w@mail.gmail.com>
From: Aaron Kling <webgeek1234@gmail.com>
Date: Sun, 29 Nov 2026 19:23:43 -0600
X-Gm-Features: Aa3M54ps9En02ZTO4Glyr-XeoIQ4Bm330jkuyHWs6qhPik52A2JpZnoq_zpfLD4
Message-ID: <CALHNRZ-WkBYhxco7VGz52YMA38gLap-sBLWL1UFJqU5Jcau6iQ@mail.gmail.com>
Subject: Re: [PATCH] drm/panel: chipone-icna35xx: Fix picture parameter set
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Jul 29, 2026 at 12:26=E2=80=AFAM Aaron Kling <webgeek1234@gmail.com=
> wrote:
>
> On Tue, Jul 28, 2026 at 10:33=E2=80=AFAM Neil Armstrong
> <neil.armstrong@linaro.org> wrote:
> >
> > On 7/28/26 03:02, Aaron Kling via B4 Relay wrote:
> > > From: Aaron Kling <webgeek1234@gmail.com>
> > >
> > > These ddic's do not handle the standard mipi dsi command for pps.
> > > Instead, there are per chip vendor commands to write the packed struc=
t
> > > directly to manufacturer registers.
> > >
> > > Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
> >
> > Any Fixes tag ?
>
> Ah oops, I did forget that.
>
> Fixes: f747473a838ec ("drm/panel: Add panel driver for Chipone
> ICNA35XX based panels")

Do I need to send a new revision to add the fixes tag? Or is there
another reason this hasn't been picked up yet?

Aaron

> >
> > > ---
> > > This patch results in no change at runtime because the ddic defaults =
to
> > > the config being set by the existing mode. The issue was found while
> > > doing testing running the panel in a 10-bit mode. But since it is a r=
eal
> > > problem, better to fix it early.
> > > ---
> > >   drivers/gpu/drm/panel/panel-chipone-icna35xx.c | 20 +++++++++++++++=
+++--
> > >   1 file changed, 18 insertions(+), 2 deletions(-)
> > >
> > > diff --git a/drivers/gpu/drm/panel/panel-chipone-icna35xx.c b/drivers=
/gpu/drm/panel/panel-chipone-icna35xx.c
> > > index 2cc16494a4cef..b2422ffc1d1c5 100644
> > > --- a/drivers/gpu/drm/panel/panel-chipone-icna35xx.c
> > > +++ b/drivers/gpu/drm/panel/panel-chipone-icna35xx.c
> > > @@ -69,6 +69,7 @@ static int icna3512_init_sequence(struct panel_info=
 *pinfo)
> > >   {
> > >       struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D pinfo->dsi=
 };
> > >       struct drm_dsc_picture_parameter_set pps;
> > > +     u8 *pps_ptr =3D (u8 *)&pps;
> > >
> > >       pinfo->dsi->mode_flags |=3D MIPI_DSI_MODE_LPM;
> > >
> > > @@ -91,7 +92,14 @@ static int icna3512_init_sequence(struct panel_inf=
o *pinfo)
> > >       mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0x48, 0x20);
> > >
> > >       drm_dsc_pps_payload_pack(&pps, &pinfo->desc->dsc);
> > > -     mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
> > > +     mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0x9F, 0x01);
> > > +     mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xC6, 0x11, 0x88);
> > > +
> > > +     mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC7, pps_ptr, 32);
> > > +     mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC8, pps_ptr + 32, 32);
> > > +     mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC9, pps_ptr + 64, 24);
> > > +
> > > +     mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xFD, 0xA5, 0xA5);
> > >
> > >       mipi_dsi_msleep(&dsi_ctx, 20);
> > >
> > > @@ -104,6 +112,7 @@ static int icna3520_init_sequence(struct panel_in=
fo *pinfo)
> > >   {
> > >       struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D pinfo->dsi=
 };
> > >       struct drm_dsc_picture_parameter_set pps;
> > > +     u8 *pps_ptr =3D (u8 *)&pps;
> > >
> > >       pinfo->dsi->mode_flags |=3D MIPI_DSI_MODE_LPM;
> > >
> > > @@ -133,7 +142,14 @@ static int icna3520_init_sequence(struct panel_i=
nfo *pinfo)
> > >       mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xB2, 0x24);
> > >
> > >       drm_dsc_pps_payload_pack(&pps, &pinfo->desc->dsc);
> > > -     mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
> > > +     mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0x9F, 0x01);
> > > +     mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xC0, 0x1A, 0x71);
> > > +
> > > +     mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC1, pps_ptr, 32);
> > > +     mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC2, pps_ptr + 32, 32);
> > > +     mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC3, pps_ptr + 64, 24);
> > > +
> > > +     mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xFD, 0xA5, 0xA5);
> > >
> > >       mipi_dsi_msleep(&dsi_ctx, 20);
> > >
> >
> > Otherwise it looks good.
> >
> > Thanks,
> > Neil
> >
> > >
> > > ---
> > > base-commit: 0d33d21e47d9dc66f91e44da3fc9220c74d93df7
> > > change-id: 20260727-icna35xx-pps-bdd353e188cc
> > >
> > > Best regards,
> >
>
> Aaron
