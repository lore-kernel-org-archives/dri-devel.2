Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C10E606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=bti2zPdl;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=TOMhpxOT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92E4810F027;
	Wed, 23 Dec 2026 08:44:39 +0000 (UTC)
Received: from sendmail-10.purelymail.com (sendmail-10.purelymail.com
 [167.104.49.244])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2B6410F0B1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 21:32:35 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=bti2zPdl2OnDSqeCaE0cGJZ5iOLc+uLE03IZRoX4lXjylgmYNEKgBeYacVWOrvBhYkHfUew16ZaCLm/QtlvlLJ94ytPsUBuu+TSb50dHFGfeu8S/HqKYpp8IXrH7krGz5vIrQ/CGlivbe/iaNYMVsjgpjqjtNJlxjY6p0KjXAK119SZFWcQLjA6gojyZInrbcj2aqEve/3zQ5HgEDH2x3Wf2UuJR4aznTfLKihLnL3n7Ago3V75hR8phL+/+KKNovIj624SsJnLF6GbHmv4ySENReTDHOS/3+Z4s+zPv4elyi92m0++4LFRdwcM39mhsh3VMLYMubeRmcUSoVvNXnA==;
 s=purelymail3; d=kmn.io; v=1; bh=5Hv8L5+hQ1xsZQAMYAhYojGJFze0H9I3I/NGpCLtA0g=;
 h=Received:From:To:Subject:Date:Message-ID; 
DKIM-Signature: a=rsa-sha256;
 b=TOMhpxOTVXsT88CZPKgoIKNSIeg7mUO801//tRZJOZ/NyvbZi6RIPqjes1PX9gmejoIuB2K8j2efOaize7r6dz2RcuA8neAh6fU8zd9ssP81VV8PohKZ3IHT+1Li1FI7l77/pf+GM4zCkAA6F+gDvZWkJdyuGKpD/BOHbun0hCL4bKGDLOI4XwCIB8lsAfHAPQdvkhqWWXO6ZETdA1v73ATFWNab/yP3eUBZhnzOz/Y4ZNjeLSXjpaN2ijZsr4wXH57SE8RKwWmGpwIzwDYP2y6kg+OTthWjy97Zi2YvuhuaJ2I+A5ts/RtiNiaeeBIunENSb6tJz4riyVWrVu7xvA==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=5Hv8L5+hQ1xsZQAMYAhYojGJFze0H9I3I/NGpCLtA0g=;
 h=Feedback-ID:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 79623:10953:null:purelymail
X-Pm-Original-To: dri-devel@lists.freedesktop.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 639419903; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 22 Dec 2026 21:21:20 +0000 (UTC)
From: Alexander Kamanin <alex@kmn.io>
To: Patrik Jakobsson <patrik.r.jakobsson@gmail.com>,
 dri-devel@lists.freedesktop.org
Cc: tzimmermann@suse.de
Subject: drm/gma500: questions about video decode, HDMI and SDVO
Date: Wed, 23 Dec 2026 06:21:16 +0900
Message-ID: <20261222212116.3013071-1-alex@kmn.io>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Patrik, hi all,

I just sent two small gma500 series (driver unload, and suspend to RAM on
Oak Trail). While working on them I collected some questions that I
would like to ask before I send anything else.

1. Video decode (MSVDX)

   gma500 has never driven the video decoder. In Poulsback [1] it works
   on both Poulsbo and Oak Trail for MPEG-2, H.264, MPEG-4 Part 2 and
   VC-1. The firmware is our own, its source is in the repository, and no
   vendor blob is needed. Today it uses its own DRM ioctls and a libva
   driver.

   Would something like this ever fit into gma500, or should video decode
   for this hardware go through V4L2 stateless instead?

2. Oak Trail HDMI and EDID

   oaktrail_hdmi_get_modes() always returns a built-in EDID, with a FIXME
   about reading the real one. The I2C adapter meant for it asks for the
   fixed bus number 3, which is already taken on my board, so it never
   registers. Would you take a patch that gives it a dynamic number and
   reads the real EDID, or should the unused adapter just go?

3. Poulsbo mode set without a valid PLL setting

   psb_intel_crtc_mode_set() logs an error and returns 0, so the caller
   thinks the mode was set. Is returning -EINVAL there fine, or should
   mode_valid() refuse such clocks up front?

4. SDVO outputs

   I have some small fixes for the SDVO code, but no monitor on these
   ports. Does anyone here have a Poulsbo machine with VGA or DVI over
   SDVO and could test?

[1] https://github.com/ishad0w/poulsback

Thanks,
Alexander
