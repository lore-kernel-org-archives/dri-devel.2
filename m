Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1584D606A32F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 02:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REbFuQ9k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C60910E07A;
	Sun,  6 Dec 2026 02:41:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB07B10E07A
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 02:41:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 869F943BCA
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 02:41:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPS id 69AFE1F0092B
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 02:41:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796524901;
 bh=YYn8Ll40FUhiWN7DfewSCp0OZPMTVuRJCy+EqARhF/4=;
 h=From:To:Subject:Date:In-Reply-To:References;
 b=REbFuQ9kZe6j0gJDFEciM4DWtYFtqamaIKulEs8QFaZAqeUfKd1XDWornAloFCxDX
 KRKz0KlJqpnCvleOKkSuViwMzycLCq+MajYk7gJpKRLMwIVLIbwbLfXp6WPKk+bE4A
 uAcAuX8a72EtSE6CHPU37faAp8hVjzxs2RZkNfaWmt9nDh4XY4rMVMnBmN13XyBi6S
 JXxL2bjBL87gc8WrPlLPArou94FA6hwAIxghMLTIvd0fYn8hcc4henL71zq0nGsZ1R
 fc2/dNBuuDf4d0e+Y8Om5SQR7YH6gqOW7hqbBWd5G5HaCzFokGkv1s1n/iZxdxOFd5
 9BtxV4dnWUUiw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix,
 from userid 48)
 id 6014F240040F; Sun,  6 Dec 2026 02:41:41 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: dri-devel@lists.freedesktop.org
Subject: [Bug 222379] [Regression] DisplayPort through an HDMI adapter sends
 signal with limited video range instead of full
Date: Sun, 06 Dec 2026 02:41:41 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_video-dri@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Video(DRI - non Intel)
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: low
X-Bugzilla-Who: adriano.lols@gmail.com
X-Bugzilla-Status: RESOLVED
X-Bugzilla-Resolution: ANSWERED
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_video-dri@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222379-2300-8EehycadGw@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222379-2300@https.bugzilla.kernel.org/>
References: <bug-222379-2300@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bugzilla-URL: https://bugzilla.kernel.org/
Auto-Submitted: auto-generated
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://bugzilla.kernel.org/show_bug.cgi?id=3D222379

--- Comment #3 from Adriano Moura (adriano.lols@gmail.com) ---
(In reply to Artem S. Tashkinov from comment #2)
> > Found previous discussion about the issue here:
> https://gitlab.freedesktop.org/drm/amd/-/work_items/6134=20
>=20
> Exactly where it should be tracked.

I didn't know there were other bugrackers for specific parts of the kernel.=
 My
initial searches didn't turn up that link. Again, sorry for the noise.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
