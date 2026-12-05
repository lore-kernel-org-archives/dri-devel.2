Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C260E606A33E
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 04:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=epDLcWzW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C61C10E245;
	Sat,  5 Dec 2026 04:06:18 +0000 (UTC)
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com
 [165.173.180.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E3CB10E245
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 04:06:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796443568; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=Sm5cCIhqLVNU1OJUy8WzWnpvC+YnfYhd2CE8IRk8Hn2w+5dOhl5Oytbxm8IeZIVYoM1zIZk3XjN4yNrl+P7nS1ZaNNtOdrxa/8GIpKJUEFLVLq3Faztxq0V2O6Atw/MNBUnosSUaxN42MbyRIvKpKqIiJrFVD8Ykcqs8aqLWpEA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796443568;
 h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=IP5UEsyfvm0ewFWPhTimZXXVXpw+vAzkkQWBlMWsXtA=; 
 b=SO9zIIUGzmRfvNlLgf8xjnuagl2AK8LFrhkX6lNWKlUd+axDZh5euR9ChFFbURUSjrT9hBoC1xfika4CFIDAB0g4XyEPQRdb4oNwVgiGtTWJbhuMA+q/B2iclJd2zRHbgUG0eFkzQBjkWEnjrOlhhFfxLsTnfGYCLZEpW6OVQks=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
 dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=epDLcWzWgkLZ1/FCXcD7wyX+n2QgRX/7CdOGbyw6JIQ2JSqowfywpfCtTiEGHY4mrTt6PCWDzGugIG9m4RBAlLNy7F0XhG/9NRIZxaEWtNTM0RXDrXVr3hoCONR1Q5LP7zQv+PkwzLfXuVLyVFJ6kutOBl+0Y5amg3cOG1It2PM=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=IP5UEsyfvm0ewFWPhTimZXXVXpw+vAzkkQWBlMWsXtA=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796443565779838.0196806223221;
 Fri, 4 Dec 2026 20:06:05 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
 id 118E218205D; Sat, 05 Dec 2026 05:06:00 +0100 (CET)
Date: Sat, 5 Dec 2026 05:06:00 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Robin Murphy <robin.murphy@arm.com>, 
 Francesco Saverio Pavone <pavone.lawyer@gmail.com>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Sandy Huang <hjc@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Jiaxing Hu <gahing@gahingwoo.com>, iommu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH v2 3/3] drm/rockchip: Map the reserved regions 1:1 in
 the DRM IOMMU domain
Message-ID: <axOLv-dNDUzEM3Ps@venus>
References: <f32c3bfc-366d-43e2-926d-8bb6366ba929@arm.com>
 <20261204153227.7794-1-pavone.lawyer@gmail.com>
 <b2d9a43d-13cd-452d-9aa3-b46df94d85e3@arm.com>
 <480259ce-4971-45d4-b34e-e8b5a8e6ee29@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="5pkq3savs6d3quit"
Content-Disposition: inline
In-Reply-To: <480259ce-4971-45d4-b34e-e8b5a8e6ee29@rock-chips.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.417.51
X-ZohoMailClient: External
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--5pkq3savs6d3quit
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RFC PATCH v2 3/3] drm/rockchip: Map the reserved regions 1:1 in
 the DRM IOMMU domain
MIME-Version: 1.0

Hi,

On Sat, Dec 05, 2026 at 10:19:07AM +0800, Chaoyi Chen wrote:
> Hi,
>=20
> On 12/5/2026 1:14 AM, Robin Murphy wrote:
> > On 04/12/2026 3:32 pm, Francesco Saverio Pavone wrote:
> >> Hi Robin,
> >>
> >> On 2026-12-04 12:00, Robin Murphy wrote:
> >>> If you reach the point of creating private abstractions of entire
> >>> IOMMU API concepts inside a DRM driver, you should probably stop and
> >>> think "Why aren't other drivers doing this?"
> >>
> >> Thank you. That was blunt, and it was right. I went and looked: no
> >> driver outside drivers/iommu walks the reserved regions the way my
> >> patch does.
> >=20
> > Heh, sometimes it's hard to see the wood for the trees when you're work=
ing backwards from one very specific symptom of a larger issue.
> >=20
> >> I am withdrawing the series.
> >>
> >> The driver already does the standard takeover. I think the real gap
> >> is smaller: the VOP2 is not stopped before it is attached to the
> >> IOMMU domain, while the older VOP driver resets itself first. I will
> >> look at that instead, and only send something if it removes the
> >> faults on my board.
> >=20
> > I don't doubt that both the IOMMU driver and the VOP drivers might need=
 a bit of smoothing out to make this properly work, it's just one of those =
scenarios where I'm almost certain that taking a step back to do things the=
 "right" way will end up being easier.
> >=20
> > And that's not to say that this "minimal glitch" approach of pre-mappin=
g the initial framebuffer prior to attaching the domain (and ideally unmapp=
ing it again as soon as we're sure it's out of use) isn't still potentially=
 worth exploring, just that I'd hope we could pull the relevant config stra=
ight out of the VOP registers, or at worst add a DRM-appropriate way to que=
ry any existing sysfb aperture. But yeah, if just stopping the thing for th=
e duration of driver registration is good enough for now, even simpler!
> >
>=20
> Yes, this depends largely on what we are trying to achieve.=20
>=20
> If we merely want to eliminate the IOMMU warnings, then resetting the
> hardware before attach, or stopping the DMA, would easily accomplish that.
>=20
> But if we want the display to remain completely continuous throughout the
> entire boot process and to transition smoothly from IOMMU disabled to
> IOMMU enabled, then it may require more effort.
>=20
> I saw some interesting examples:
>=20
> - Exynos uses a default domain.=20
> - Msm mdp4/mdp5 disable display before attaching IOMMU.
> - i915 wraps the reserved region as a GEM object (DRM framebuffer)
>   and displays it.
>=20
> If we adopt an i915-style takeover, perhaps we need to do the following:
>=20
> {
>   rockchip_gem_alloc_object() /* alloc object */
>   drm_mm_reserve_node() /* optional? reserve old iova */
>   iommu_map_sgtable() /* map old iova to new GEM */
>   /* copy old fb data to new GEM */
> }
>=20
> /* Now iova is in private domain */
>=20
> rockchip_drm_dma_attach_device() /* IOMMU take over! */
>=20
> /* after userspace take over */
> {
>   iommu_unmap();
>   drm_mm_remove_node();
>   drm_gem_object_put();
> }
>=20
> This looks more like something done in the DRM world.=20
> Robin, what do you think of this? Thank you.

FYI there is some ongoing work for generic DRM helpers regarding DRM
state readout from prior boot stages (I haven't found the time to
look at this closer myself, so not sure how much they help with the
IOMMU specifically):

https://lore.kernel.org/dri-devel/20261127-drm-state-readout-v10-0-0259582d=
45a8@kernel.org/

Greetings,

-- Sebastian

--5pkq3savs6d3quit
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsTjaQACgkQ2O7X88g7
+pqj3Q//Sm0t+zgG840tDiRisM0FOpdJEu0QDG71etpNT34TSIbI71VdWmhkkYG1
CAbism1CQdcIv2wltF2tYGXQ6NKvJG7P39ctxQNmdFmYJdWgkdYMPsbnLOxNnBCX
MZEVLnCXlYLaK8tyluvTipYKIKn7d61ILmMwn6JbWKY3yyNG+bzY8Glmu+jH+3GX
7PVNBVzT+bjvRAOIMJbymzoajm697YTdWU5IDKrUSCynNqzGDxjfXBuNT3ziEzGF
I8Hr5bQkvzyJRpt7uPTx+awSNK9ZS80xrCJmas4Ag7lby84NwMVPEykwO7bKQjmC
sAimvbcnxNtuKU1STHssO3OT7yslf0CNOnRcPMS/+PqEqWpAddFQN6TVReOYr0EX
xqzs0OiwBn93LZg96C8tnObhSMkXg8SpTPafL0dC/OAYJyuPoBxqFhsO5mSvvI7A
TA7IKz7lsI36eh+HliaI9Usyct3JlXoZ0yfwg7+khStmImFxMFUOuo9AMvoExuaG
Px8vTqmHdza0AcFU6J5Yh9EEqDN0Ff1cuEQvqUzmCN1rZiLAtXpgy1a0Sdc4aPyQ
p/02imkW72pRddDueL1ETyKYgc/0Wmu2hXLGpwgqarVEScdBXv5lINFoMubMbsrz
xKHfksy8fypzCqo8XYgccpo8E2yBYpsry98/wiGPw++abGYiFXE=
=Wbki
-----END PGP SIGNATURE-----

--5pkq3savs6d3quit--
