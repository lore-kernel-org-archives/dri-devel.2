Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB61E606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 09:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYVnxaFy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0458510E136;
	Sat,  5 Dec 2026 09:46:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 184A210E136
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 09:46:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 20EBF60620
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 09:46:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPS id CF23B1F00936
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 09:46:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796464011;
 bh=s4fczSKc794V1KLAWnzGRHLuNIUK8NlX+AnVjY5Qk5s=;
 h=From:To:Subject:Date:In-Reply-To:References;
 b=gYVnxaFyloYlLxJ3uFGA9hqfBkFQxVRI3Uy0DWMirZUoXulJZpBFgCgjhQbFPIdww
 p1iyBizuONhsYKtGr1gr7jRZfCAjYvasOCTG2Et2clNDC3X13DMR4nmYTXFXqiDYQ8
 wAclVni7Gys1sldRi0/f+Azfj8rvstJAmqssfayoFgzzQRQ5LVkT0HJjEye6NTp+Qf
 pczxmrLt9jTRARFf7vLtDdKLBWeO8so3Ne3VRDfzHnij56xuN6xcRXbOUWlJ5znCWF
 iQI9L7CBt98K7UknNV5JQRr6C661fguqjkKcik2U5LIcZsq+PllfLI+ca8q8fY007j
 6dMEW9T5SykiQ==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix,
 from userid 48)
 id C72C6240040D; Sat,  5 Dec 2026 09:46:51 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: dri-devel@lists.freedesktop.org
Subject: [Bug 222379] [Regression] DisplayPort through an HDMI adapter sends
 signal with limited video range instead of full
Date: Sat, 05 Dec 2026 09:46:51 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_video-dri@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Video(DRI - non Intel)
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: low
X-Bugzilla-Who: aros@gmx.com
X-Bugzilla-Status: RESOLVED
X-Bugzilla-Resolution: ANSWERED
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_video-dri@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: resolution bug_status cc
Message-ID: <bug-222379-2300-EyAHF3Cvgl@https.bugzilla.kernel.org/>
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

Artem S. Tashkinov (aros@gmx.com) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
         Resolution|---                         |ANSWERED
             Status|NEW                         |RESOLVED
                 CC|                            |aros@gmx.com

--- Comment #2 from Artem S. Tashkinov (aros@gmx.com) ---
> Found previous discussion about the issue here:
https://gitlab.freedesktop.org/drm/amd/-/work_items/6134=20

Exactly where it should be tracked.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
