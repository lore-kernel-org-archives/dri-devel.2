Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9C7606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kF2b0Xeq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC496112D3D;
	Thu, 10 Dec 2026 17:38:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27210112D3E
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 17:38:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3C024605CF;
 Thu, 10 Dec 2026 17:38:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F8701F00936;
 Thu, 10 Dec 2026 17:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796924328;
 bh=LB/LQiMPXkmCBlZ0ngiK4cbPed0JJb9HxfCC2aXreAg=;
 h=Date:From:Subject:Cc:To:References:In-Reply-To;
 b=kF2b0XeqogjgzJ4jLBO1fEP2AO7Up/nCOwL3lGRidWkk4ymF6b9DoRobnqQkBmphG
 ACLv4bHWN/YIA0oIPGh/pP07+nNhZ9nUKmePkr8qGp/PIL+248Pwb5shlXMrNoPTt1
 2iP5ifCrQD+frcu3v1KP/aTWpDQlroKDMyVU/EjseZtoSqujQQ4ly8+LhPaX6y0HU+
 FWrAuU3bzEasquVefnixJuirfK1B75iadgWj0IjuGLAGcGXiTGRa35eo5Uzk4QY0uM
 RG0qA/c2xsJ2c/MItlGS+Q3Hp2PEQlSlLDCCULWuAOlc3wMsjbqnzKQV8l9JD43g7i
 mEsXaX8PwRWAA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 18:38:45 +0100
Message-Id: <DNH8IF3TGGC2.163GJ8LFWH3G8@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: linux-next: manual merge of the drm-tip tree with the drm tree
Cc: "Mark Brown" <broonie@kernel.org>, "Raphael Gallais-Pou"
 <raphael.gallais-pou@foss.st.com>, "Dave Airlie" <airlied@redhat.com>,
 "DRI" <dri-devel@lists.freedesktop.org>, "Linux Kernel Mailing List"
 <linux-kernel@vger.kernel.org>, "Linux Next Mailing List"
 <linux-next@vger.kernel.org>, "Pengpeng Hou" <hppiscas@163.com>, "Alex
 Deucher" <alexander.deucher@amd.com>
To: "Alex Deucher" <alexdeucher@gmail.com>
References: <axq3MliwtNjjHPNt@sirena.org.uk>
 <781e98e3-6e0f-4d2d-b454-cc8f30eb4095@foss.st.com>
 <b160bcb0-0e96-4143-aeb6-3819f9862558@sirena.org.uk>
 <DNH60F4TZ6TI.3OX2QI54XIKY1@kernel.org>
 <CADnq5_MUUXRSkN_BbG=xa=Mdq7SvE5HmRc1oK6Avn5LmNcwYdw@mail.gmail.com>
In-Reply-To: <CADnq5_MUUXRSkN_BbG=xa=Mdq7SvE5HmRc1oK6Avn5LmNcwYdw@mail.gmail.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 10, 2026 at 6:25 PM CET, Alex Deucher wrote:
> + Harry, Leo
>
> On Thu, Dec 10, 2026 at 10:51=E2=80=AFAM Danilo Krummrich <dakr@kernel.or=
g> wrote:
>>
>> (Cc: Alex)
>>
>> On Thu Dec 10, 2026 at 3:56 PM CET, Mark Brown wrote:
>> > On Thu, Dec 10, 2026 at 03:51:17PM +0100, Raphael Gallais-Pou wrote:
>> >> On 12/10/26 15:29, Mark Brown wrote:
>> >
>> >> > from the drm-tip tree.  This went wose than I'd hoped, I think I mi=
ght
>> >> > merge drm-tip before drm tomorrow, that seems more likely to DTRT.
>> >
>> >> I'm truly sorry for this trouble.
>> >> I don't recall having merge conflict when I push onto drm-misc-fixes =
earlier
>> >> this week, which is odd considering your conflict.
>> >
>> >> If there anything that I can do to help ?
>> >
>> > This should all be sorted out by the transition to the drm-tip tree on=
ce
>> > that's completed I think, it just looks like a typical noisy DRM confl=
ict.
>>
>> Ok, so this is an interesting one. In your previous reply [1] in the oth=
er
>> thread you mentioned:
>>
>>         drm-tip is actually just after drm currently but I expect it'll =
work out
>>         until drm gets dropped.
>>
>> Considering this, I can reconstruct this conflict.  The actual conflict =
is
>> between drm-fixes and drm.  drm-tip already has a resolution for this.
>>
>> Now, since you merge drm-tip *after* drm, you already have your own reso=
lution
>> of the conflict, and since your resolution and the resolution in drm-tip=
 differ,
>> you get this conflict.
>>
>> If you move drm-tip before drm (or just remove drm; Dave please ACK) you
>> shouldn't see any conflict for this at all.
>>
>> That said, I'm not entirely sure the resolution in drm-tip is correct.
>>
>> @Alex: To me it looks like Mark's resolution is correct, can you please =
double
>> check the resolution in drm-tip? If I got this right, it should be commi=
t
>> dab95b94f727 ("2026y-11m-25d-14h-36m-36s UTC: drm-tip rerere cache updat=
e") that
>> carries your resolution.
>
> I don't recall running into this myself, but I went ahead and reverted
> that and redid the resolution.  Seems correct.

Thanks! This now also seems to match Mark's resolution.

>>
>> Thanks,
>> Danilo
>>
>> [1] https://lore.kernel.org/dri-devel/2f2a886e-4d28-40ee-aa21-163425a73b=
b9@sirena.org.uk/

