Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0AF606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 19:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=aYkQA6vg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D90D10E326;
	Sat, 19 Dec 2026 19:48:29 +0000 (UTC)
X-Greylist: delayed 2283 seconds by postgrey-1.36 at gabe;
 Sat, 19 Dec 2026 19:48:22 UTC
Received: from outbound.ms.icloud.com (ms-2004e-snip4-3.eps.apple.com
 [57.103.74.194])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F58210E18F
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 19:48:22 +0000 (UTC)
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-3a-60-percent-5 (Postfix) with ESMTPS id
 D77401800359; Sat, 19 Dec 2026 19:10:17 +0000 (UTC)
X-ICL-RepId: 01a28fb6-48d3-72d2-8253-8a838b7f7fb6
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai;
 t=1797707418; x=1829243418; bh=aVxJYZRh5QFrQj7wQYojIX5jYDNUksic45fFOo1Niwg=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=aYkQA6vgk9bwv2EuGWw713Vlydkw6zRQQvveWaVhHOyCiYrkL6BYGjoW9+x2HEIX9A+QROaTZWf/p2/bIAHXBOqgbr8ik2sJm4onWRVHSijQSplNL+eqDjGoJB6Zyfz4cpPrLNp2/vUYV+Jhyg48QjHi8CiNO/ZudT9uj1MdNR2c2rNPnrrkPal2FiRyxJ1JbUTQ6peENXflc1v21An+JXc1xYq4waZPw/hhx7MgMe1Q1d4KoO+hCLxZpCWoNMA1Oo/3Nv6AlWtPsim67aGnQEheMy2CyeLY9lmkWrbZv8LnmeRbRMo52vrk13FuK17/eRCoq4s7cf9oJQwoEtkdBg==
Received: from smtpclient.apple (unknown [17.156.208.39])
 by p00-icloudmta-asmtp-us-west-3a-60-percent-5 (Postfix) with ESMTPSA id
 C498D18001E3; Sat, 19 Dec 2026 19:10:16 +0000 (UTC)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81.1.12\))
Subject: Re: [PATCH 1/6] drm/atomic-helper: Limit run-ahead of fake commit
 only commits
From: Yoonsik Park <park.yoonsik@icloud.com>
In-Reply-To: <20261117200253.27078-2-ville.syrjala@linux.intel.com>
Date: Sat, 19 Dec 2026 14:10:14 -0500
Cc: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <BC5410E7-D4C7-4A9A-898C-9166BDED1829@icloud.com>
References: <20261117200253.27078-1-ville.syrjala@linux.intel.com>
 <20261117200253.27078-2-ville.syrjala@linux.intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>
X-Mailer: Apple Mail (2.3826.700.81.1.12)
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA3NiBTYWx0ZWRfX7Qsju6f89P2c
 cRtqquhd6im4ayU1LE+olRx7pUSzPH1rP4vH07q4a/pFN8M5XlQXQ+6Z6YpWLq3A7UGT1R1HMN7
 A+5L/NmfXK45aCUwyXSztEomR5pLTnk=
X-Authority-Info-Out: v=2.4 cv=B/MsQ+tM c=1 sm=1 tr=0 ts=6b26d69a
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=vw4Rg2YmKaMA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kibvr5HLtuNvmma_iept:22 a=hnSFvG8eRDSKuwTuik2m:22 a=QyXUC8HyAAAA:8
 a=mLClBUS7IhewhFa-g-wA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: d47n8P5V6trlOEEUEJsDb_l8ayAJYpgy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA3NiBTYWx0ZWRfX4JVr8b7OOS2T
 OfIUyPYCZAMhLquZ4xJKMSaLbvdQwJ/1sTHC5z9Fy2xMsr4eXLBAj23SDjQPk1TdkvWcDc+1ykI
 hzOiyRKW3kxBXA8SWMRBj2xn9KvIK2GBnp8JSHr1wVy6vdtsTyS6yPyEOZdEdbEmKxBh1GqopIQ
 rvkc9IdO7KsJ1nxdDTNqV+pwJNob6hgG0eY+8wM+8Hf8J2dlD1NvH8Zd/agTdwidsgUVZJ7O8lI
 AnI9zrogy5z5OblnK+l/Bjut8bawdEYDd7Rsc5wQ16iqirBW2iugBfKFFrqRXSG/Qaqv+S4APNx
 HtY2VZfmC3YwSmOHFLxyuxWxnYsp4dSAtB1VnqLfXCOfqmeFL/VnnBJrJCoT0Y=
X-Proofpoint-ORIG-GUID: d47n8P5V6trlOEEUEJsDb_l8ayAJYpgy
X-JNJ: AAAAAAABFjwrs0yh8Ws+fykrio9g4veTOoE3DwFlh5UAoNXDzYIr+e/Xq5H64WO7Z2xGyi
 9oZPnNpgqKsq7IIKJpReYSAHn1lHoqqsKefCYC+YY2I07/9MISsYL7kMdEJ5iDX/kMzyGN
 UzaoZtohwxyUS7imvDsWv9/H+wpmctGkoU5dD7CHP4Rg9N3bb9ZT4GTqXBFqSDIGvDfEzM
 kL6Jqxz5kuTDcM8e5Ufy4m6spBs7Rex5nxTCS24fRPPweW5gyAXGIoYshcUPmWjdloHnb4
 fK2vuh3z5of+9dxSEeMyN8EtDU1607Dge7U1MaUbwGXSSV9zdo0epazuul4iaUOlqwkSeq
 TKvhC1MEy3fZpRqptKAURC2cuc8L7buc421uLYgZYHgOCt7rrvcdPWum/5/vhDiEKsSrZ2
 p6YUNnYP0RtV976XwlY0QW5vy+axiMW1/vTXfwszcjldkByzD/LCFG12tDj188CwkgUKa/
 mXfv0MnzkqTolzF8vWk1WxJ50547q1foYpxQvdy8mdyhH+N1XHBIxGCjR29mWY52PMscVy
 5+GYH2OEonqCYLW2QgF0cPLT4BDx8s/IekJBE9436rtqiB5DE7gB0pWnLj/uVgcalBTNaY
 MbwBFWFpsTGhLRJdaMsmODZBVm7ABUuxroBsnd70KeIuemIRmUN3Ks4J+H/N84v6m4cKLC
 TEKNWMmXxYmozW8c/0OPWukLHjjil5EK3lzsvuLAV8jhjN1Pxxv8stoxNlW9iBsv5fOJvN
 imQI6b2XwQUW5q9cc0yF2EYvbtLX9Le6KwntIQO+e4sOSdHlJlDk7VHAgWxdy2knrpYBMW
 /F0nK3ig66YO+SX879hvIOsb8JK8nxcdjFqeFGLLTnMzpZwskoqEXaA51GfaCDNHCOGhT/
 TD4LE21Ht2rWhKdRaCNtnsbFjLBH/tWkiGQXHB6nOLmsRrja7jqlArbzVdlyc5dmDxP6oj
 2nm37u/lsgZMxnofPDcBdveE4CdmswL//4qsL5fi2c8a1c2aEPr5x9QHitisrw3hT3gise
 GBFkTYTZDYLlUfy7ILj5dnGKMPyMg+U19KwgMb047IFPgSRM18uOYwNAj/1SRJd0fJXQ7A
 x9UYegiRMyhSZHPn8UMztW+rbyDchIMZi65cGCOm292FD7kHY6WM5R6b4ucTIvkTqwMIbo
 a2ctxIdobm9XV8n+2oPz7qJii1wpd3pA7j7sZ0S3Z2f+3VK4Zu2OMkZks9Pu+n8kCFrWCs
 dYl1m95Ap+8=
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Ville,


I ran into the same spurious -EBUSY issue on Apollo Lake running
Sway/wlroots, particularly when the cursor plane was disabled.
A single spurious -EBUSY can stall rendering indefinitely, as no
subsequent page-flip event is generated to drive the next repaint.

My initial workaround skipped the flip_done admission check for
planes that remained disabled across commits, but your early
completion of fake flip_done addresses the issue more generally.

On Nov 17, 2026, at 3:02=E2=80=AFPM, Ville Syrjala =
<ville.syrjala@linux.intel.com> wrote:

> So wait (interruptibly, with the usual 10 s timeout) for the previous
> fake commit's hw_done in drm_atomic_helper_setup_commit(). This limits
> the depth of fake commit only commits to one, without relying on
> -EBUSY. CRTC commits are left to stall_checks(). Do it in
> setup_commit() rather than swap_state() so that it does not depend on
> the driver's stall choice, and so that an interrupted wait is cheap to
> unwind.

Would it make sense to return -EBUSY instead of waiting for hw_done
here for fake-only nonblocking commits? This would preserve the
existing nonblocking admission semantics for fake-only commits while
avoiding an additional synchronous wait in the ioctl path.

For commits containing a CRTC, throttling would remain handled by
stall_checks(), with hw_done ordering enforced by the existing
dependency waits.

I've tested this approach on Apollo Lake with Sway and observed no
further commit refusals. I've also prepared KUnit regression tests
for fake-only admission behaviour, which I can share if useful.


Thanks,
Yoonsik Park
