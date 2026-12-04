Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B93606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=CwlP3We1;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=cS7eHYtb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7EE610FC72;
	Tue,  8 Dec 2026 15:44:57 +0000 (UTC)
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97F8110ECD1
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 21:48:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796420911;
 bh=OK8Kik2sTAKVdSv7WsIGKBMjtXPhjgQ1nLbFbNTzlM0=;
 b=CwlP3We14w93jDU+fTB88ReW9l/NsNMvM5RxtsPdU+MsI3MW0IeKhzq06/gnCDcPlbRtyOdiC
 7aTVW3ypw9yfuHnW3cMdlYvcPHkthXeM2FN2m4BgkcrEbECJq5O2lkKHItyszmlC4bkvX2cLycH
 m+BcfphcLTtyq4dth47W0iA=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796420911;
 bh=OK8Kik2sTAKVdSv7WsIGKBMjtXPhjgQ1nLbFbNTzlM0=;
 b=cS7eHYtbaHfKNIN9dgUAYuOAJf3wi26Xon11TNZiaLs3U0aAeSSb7nUaZ1wD9tFbNXaSLP97Q
 Df2PHyfbWl5ada21RgBz+BC+vxbRxlEyUHjP6tsx3SUdA+s0ke8oXxH1vV4T20VFpjhqNLrN8pg
 OLtuE6iwaR3QOXzq6Csp/Vs=
CFBL-Feedback-ID: 6b13352dbdf6700a868ff8a1:752b450d98e3391abd1de7e206e2ef49
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b13352dbdf6700a868ff8a1
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <19567e04deaeac6d444ccc9fc0ca61a8dd348d47.camel@maintainer.cc>
Subject: Re: [PATCH] Revert "nouveau: pci: quiesce GPU on shutdown"
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Thorsten Leemhuis <regressions@leemhuis.info>, David Airlie
 <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, Danilo Krummrich <dakr@kernel.org>, 
 Marek Vasut <marex@nabladev.com>, Li Chen <me@linux.beauty>, Maarten
 Lankhorst	 <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Ole Carlsen <ole.carlsen@tutamail.com>, Simona Vetter
 <simona@ffwll.ch>, Thomas Zimmermann	 <tzimmermann@suse.de>, Uwe
 =?ISO-8859-1?Q?Kleine-K=F6nig?= <ukleinek@debian.org>, 
 linux-kernel@vger.kernel.org, nouveau@lists.freedesktop.org, Linux kernel
 regressions list <regressions@lists.linux.dev>
Date: Fri, 04 Dec 2026 16:48:28 -0500
In-Reply-To: <b27e10f8-840b-47ca-a5e6-50db3a73313d@leemhuis.info>
References: <20261025213027.842978-1-marex@nabladev.com>
 <b27e10f8-840b-47ca-a5e6-50db3a73313d@leemhuis.info>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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

Hi - did Dave ever pick this up? I'm back so I can look at this if not

On Thu, 2026-11-26 at 08:58 +0100, Thorsten Leemhuis wrote:
> On 10/25/26 22:30, Marek Vasut wrote:
> > This reverts commit 310326bb7df4bba094a3fc60364c641c547fd923.
> >=20
> > This breaks shutdown on ThinkPad W510, without the offending commit
> > the system normally powers off, with the offending commit the
> > system
> > ends up spinning indefinitely and the CPU fan goes full throttle on
> > shutdown.
> >=20
> > The behavior was already reported in debian bugtracker multiple
> > times
> > for various other computers too, and git bisect lands as this
> > commit.
> > https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D1141969
> > https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D1146033
>=20
> @airlied: given that you recently applied a few nouveau bugfixes,
> could
> you maybe pick this one up, too?
>=20
> I'd even say it's eligible for -fixes, as I'd say this is still a
> somewhat recent regressions and the fix hence "should be expedited",
> as
> Linus said some time ago[1].
>=20
> And to make it obvious: this will reintroduce warnings during kexec
> the
> commit being reverted tried to fix. YMMV, but that seems like the
> smaller problem.
>=20
> Ciao, Thorsten
>=20
> [1]
> https://lore.kernel.org/all/CAHk-=3Dwis_qQy4oDNynNKi5b7Qhosmxtoj1jxo5wmB6=
SRUwQUBQ@mail.gmail.com/
>=20
> > I tested the revert with Linux 7.2.12 from debian unstable, not
> > next
> > or drm trees, mainly because it was easier with debian test-patches
> > script on that machine.
> >=20
> > Signed-off-by: Marek Vasut <marex@nabladev.com>
> > ---
> > Cc: Danilo Krummrich <dakr@kernel.org>
> > Cc: David Airlie <airlied@gmail.com>
> > Cc: Li Chen <me@linux.beauty>
> > Cc: Lyude Paul <lyude@redhat.com>
> > Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
> > Cc: Maxime Ripard <mripard@kernel.org>
> > Cc: Ole Carlsen <ole.carlsen@tutamail.com>
> > Cc: Simona Vetter <simona@ffwll.ch>
> > Cc: Thomas Zimmermann <tzimmermann@suse.de>
> > Cc: Uwe Kleine-K=C3=B6nig <ukleinek@debian.org>
> > Cc: dri-devel@lists.freedesktop.org
> > Cc: linux-kernel@vger.kernel.org
> > Cc: nouveau@lists.freedesktop.org
> > ---
> > NOTE: Maybe the revert is not the ideal solution, but it does fix
> > my
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 problem, and I think being able to shut =
computer down is a
> > good
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 functionality to have.
> > ---
> > =C2=A0drivers/gpu/drm/nouveau/nouveau_drm.c | 32 ----------------------=
-
> > ----
> > =C2=A01 file changed, 32 deletions(-)
> >=20
> > diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c
> > b/drivers/gpu/drm/nouveau/nouveau_drm.c
> > index 5e1336615cf6d..36c74f9edaa83 100644
> > --- a/drivers/gpu/drm/nouveau/nouveau_drm.c
> > +++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
> > @@ -1090,37 +1090,6 @@ nouveau_pmops_resume(struct device *dev)
> > =C2=A0	return ret;
> > =C2=A0}
> > =C2=A0
> > -static void
> > -nouveau_drm_shutdown(struct pci_dev *pdev)
> > -{
> > -	struct nouveau_drm *drm =3D pci_get_drvdata(pdev);
> > -	int ret;
> > -
> > -	if (!drm)
> > -		return;
> > -
> > -	if (drm->dev->switch_power_state =3D=3D DRM_SWITCH_POWER_OFF
> > ||
> > -	=C2=A0=C2=A0=C2=A0 drm->dev->switch_power_state =3D=3D
> > DRM_SWITCH_POWER_DYNAMIC_OFF)
> > -		return;
> > -
> > -	ret =3D nouveau_do_suspend(drm, false);
> > -	if (ret)
> > -		NV_ERROR(drm, "shutdown suspend failed with:
> > %d\n", ret);
> > -
> > -	pci_save_state(pdev);
> > -	pci_disable_device(pdev);
> > -	pci_set_power_state(pdev, PCI_D3hot);
> > -	/*
> > -	 *=C2=A0 This is just to give the pci power transition time to
> > settle
> > -	 *=C2=A0 before an immediate kexec jump. it=E2=80=99s mirroring the
> > existing
> > -	 *=C2=A0 nouveau_pmops_suspend() behavior, which already does
> > -	 *=C2=A0 udelay(200) right after pci_set_power_state(...,
> > pci_d3hot). In
> > -	 *=C2=A0 ->shutdown() we=E2=80=99re allowed to sleep, so I used
> > usleep_range()
> > -	 *=C2=A0 instead of a busy-wait udelay().
> > -	 */
> > -	usleep_range(200, 400);
> > -}
> > -
> > =C2=A0static int
> > =C2=A0nouveau_pmops_freeze(struct device *dev)
> > =C2=A0{
> > @@ -1480,7 +1449,6 @@ nouveau_drm_pci_driver =3D {
> > =C2=A0	.id_table =3D nouveau_drm_pci_table,
> > =C2=A0	.probe =3D nouveau_drm_probe,
> > =C2=A0	.remove =3D nouveau_drm_remove,
> > -	.shutdown =3D nouveau_drm_shutdown,
> > =C2=A0	.driver.pm =3D &nouveau_pm_ops,
> > =C2=A0};
> > =C2=A0
