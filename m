Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F36606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 00:31:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FG8WOs4S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 36C9A10EBA1;
	Fri,  4 Dec 2026 00:30:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A823C10EBAB
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 00:30:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A4E8B61367
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 00:30:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPS id 5C0141F000CE
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 00:30:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796344252;
 bh=g7cjvle/VP9ire71x05vHH2nvYHPDRqxWOnHRGmOBo8=;
 h=From:To:Subject:Date;
 b=FG8WOs4SnRlsz271oZgc7/8qmdoRtV5gOJE5m1dihY3xWYGMf0xw/merepuwLTjaX
 8TKqpftroYSPatXZv8kazjnQCVtawKsCYiUqaXnKVCTWHZgN8398TiNKcljyKh4Ldg
 i/Tw99q2QiaHUARy6pZ9N/uJiowfFV50hiIUDqEy0T0YdMJE5yOlxMzbgYLQogWDU8
 q+ujNXtzD0ytAWWRyJgh1tl7BHXMgP3sr5jVHtQUd4Hi0GLq9EaMGOYT8dG6GiTayO
 OgN3WJNFLHZU67CY9CC+pZAXUSerNFr2H8l0zCAAkRGSaRGu8gIva+F8N/1DjDek7v
 M7lOlxpHPDdNA==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix,
 from userid 48)
 id 54992240040D; Fri,  4 Dec 2026 00:30:52 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: dri-devel@lists.freedesktop.org
Subject: [Bug 222379] New: [Regression] DisplayPort through an HDMI adapter
 sends signal with limited video range instead of full
Date: Fri, 04 Dec 2026 00:30:52 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: AssignedTo drivers_video-dri@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Video(DRI - non Intel)
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: low
X-Bugzilla-Who: adriano.lols@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_video-dri@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 cf_regression
Message-ID: <bug-222379-2300@https.bugzilla.kernel.org/>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://bugzilla.kernel.org/show_bug.cgi?id=3D222379

            Bug ID: 222379
           Summary: [Regression] DisplayPort through an HDMI adapter sends
                    signal with limited video range instead of full
           Product: Drivers
           Version: 2.5
          Hardware: AMD
                OS: Linux
            Status: NEW
          Severity: low
          Priority: P3
         Component: Video(DRI - non Intel)
          Assignee: drivers_video-dri@kernel-bugs.osdl.org
          Reporter: adriano.lols@gmail.com
        Regression: No

After upgrading from kernel 7.2.13 to kernel 7.3.3 my display colors were a=
 bit
washed out in both SDR and HDR modes. Suspecting the classic video range
mismatch, the TV "Video Range" setting were changed from FULL/AUTO to LIMIT=
ED
and I was able to restore the picture quality and thus confirm my suspicion.

HDMI Deep Color is active
The TV is set to PC mode (AKA 4:4:4 passthrough)

This is not an ideal solution as this is not the expected behaviour for PC
output with a display that properly handles PC video signals and also
introduces more banding artifacts/quantization error, specially in HDR mode.

I would like the previous behaviour restored or at least a rationale as to =
why
it is behaving this way.

I've made sure to downgrade only the kernel and confirm that no other packa=
ge
(like kernel firmware packages, mesa packages) is the source of the issue.

I have no idea what chip or firmware is inside my DP adapter, but would gla=
dly
do it if instructed.

Distribution: Fedora 45
Graphics: Radeon RX 6700XT
Driver: AMDGPU
Display: LG G3 (HDMI 2.1 TV)
Adapter: Unknown/Generic DisplayPort -> HDMI 2.1 adapter

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
