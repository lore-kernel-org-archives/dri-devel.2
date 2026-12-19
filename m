Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF8A606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 20:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=S7oBvpJQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7A0E10E8B7;
	Sat, 19 Dec 2026 20:20:28 +0000 (UTC)
X-Greylist: delayed 1800 seconds by postgrey-1.36 at gabe;
 Sat, 19 Dec 2026 20:20:21 UTC
Received: from outbound.st.icloud.com (st-2001l-snip4-11.eps.apple.com
 [57.103.76.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D99C410E83A
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 20:20:21 +0000 (UTC)
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-east-1a-60-percent-9 (Postfix) with ESMTPS id
 96921180019B; Sat, 19 Dec 2026 19:42:50 +0000 (UTC)
X-ICL-RepId: 01a28fd4-1495-7cf0-b479-72498de7ee2b
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai;
 t=1797709373; x=1829245373; bh=uawdL8t2gzKQ5bdMy+k0fYvwLuNNxy2pD/AFIhrwXgs=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=S7oBvpJQeDStneJbww4m2BAvWMSfiwnTlyo967j0p1OliIe8BWiZ2RhXNxuh2GHJwz4nfBvpIxtDZrZaMytE7c+B+A7PCwTENzCehEzMLspI4bhyDvRIPfn6cRdILByzyXod71LH4IFNQIqDwCfJX1NviEguJHHHk+S8j6/Tb/vmuSxGvX1heuKr4mnktvnlTVD+ZFnf5IU3T+cA0U4KiE3jSukJuu3MZ6bJDzKb510+jU603lDa2lC3lS1JmPPUXr5HJYPsRPqgFULHUQpkHjBNf1/FSBIK024t4o0EqpB8bR7I2TM6UqvvufyEKIaVtgIVIwILAWFZtdlYDpIHnw==
Received: from smtpclient.apple (unknown [17.156.216.30])
 by p00-icloudmta-asmtp-us-east-1a-60-percent-9 (Postfix) with ESMTPSA id
 89BD6180011C; Sat, 19 Dec 2026 19:42:49 +0000 (UTC)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81.1.12\))
Subject: Re: [PATCH 1/6] drm/atomic-helper: Limit run-ahead of fake commit
 only commits
From: Yoonsik Park <park.yoonsik@icloud.com>
In-Reply-To: <20261117200253.27078-2-ville.syrjala@linux.intel.com>
Date: Sat, 19 Dec 2026 14:42:48 -0500
Cc: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <648CEDEE-9366-45B9-A5C1-8CEBBDF419A8@icloud.com>
References: <20261117200253.27078-1-ville.syrjala@linux.intel.com>
 <20261117200253.27078-2-ville.syrjala@linux.intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>
X-Mailer: Apple Mail (2.3826.700.81.1.12)
X-Authority-Info-Out: v=2.4 cv=Caydd7rl c=1 sm=1 tr=0 ts=6b26de3b
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=vw4Rg2YmKaMA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=wbbCu9YnSpm8ZdSLOl1R:22 a=-FrFFRAKu6jp7n_x08k1:22 a=QyXUC8HyAAAA:8
 a=mLClBUS7IhewhFa-g-wA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: e9-DXLGYkwc5GBsrvNuK0E4oiTLxnHqd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA3OCBTYWx0ZWRfX3vBv2V3Lr0DP
 tEZVRsEv984c7s10G6NPdsoR2tDAn26nEhOIdEmrNUGEuCLpF99cVS3I0flbeS6BpcVzAgJgqD6
 lLk+4vUkiZgFJaaaRAhnwsxbxPdtGAU=
X-Proofpoint-ORIG-GUID: e9-DXLGYkwc5GBsrvNuK0E4oiTLxnHqd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA3OCBTYWx0ZWRfX06w1eIEoLVSF
 3tUju783zHBzwM5fgVnMKxr6PC82pTcUScYAIq6+a3zFN51yOrq2TV6byl+E3jr2r4ba7N+CAmD
 i3AA4yVLqhcTbpo8pRncu0G2yVIn3v1XM/hT2pKzGVCm7HDAVAJ+Ga61U4RLwk3XezB1+yuNUwz
 NbLwfYL78yyyMR6b2wf7DQwLJ9qGMzpHEmoETr8YrgI63IASMGzb64Jv7uSkVjB+vgZYWFpuhAD
 I9dmBZtg56IAJoX5MhnxfBnHhlZ4NefG9BXSM2E9X0aFk/QPcICuq84mxxlxhOtlblafBT0ZVDk
 bm8CWje15rtcaqqFKX4g7oxanPQ9awGAM1ihU9RKp02wYyjcuRe5Oat2UYz8wU=
X-JNJ: AAAAAAAB+QHY0xqbe+koEdEwyMCEwg4JZgRnB4fqqmQifLS+ZN0bKANiy3RPm1zFeBn3P+
 alM3kwFxsGqz+8TDVIzJ0750dn886vL2fVjkouYkjgxrhNtvaqzbEoJFm2YK5PDAM9ZNHt
 p8GexLafEiGzGJyPteyX+0YyOE+NEtQn/UbO+OY+pcdMLnhUGhyEkOJiQCks7k8vHrlAWI
 Db1GtvMJ2yVAB/90CEBTjHPLst4Wc/kSn4X2F1P5FqYlWh2fGFDdipbAERlmriBa0TGBht
 POs64KtoCTBi9UKIzGRgWfCJ+vHwFcDtjDfrlNK18pWsFRldgJqY9zCNH8yGhKfu4RUcc3
 k9h+kTZYDQO3Z3IC7FP17Mh3vJDYaPArxXlncEu6lMhFWwTgdnpFACYUKfkNTvIM/lG1CE
 9j8A2dwWFpG/4na4pUnQoIPCx9PF39pVTyE4XnvKXGYVR/blbd1cHWo+MULZ8kTv21KJNa
 jLRCHJsBk/6tHtusZjxoPpDRNYFH1ac+zZ/WvRidQpGBbo3PCOKBvCIhuyIaE0XoU+8/on
 iHSyrhdLKQpxL1+aJ0OALocwR3zRQDEOFtJgVmEd/Ik4VH/yFbLlJcyfmKG11ePeWbmpm9
 0n0cccE+A3GMYgffkLxCocmjZ9evzcAAcwWklHDiBCA4ZoEayy+v4kL91xEGl1sY0IwRpn
 rlAWvKjyJduQIX9MkknNHbsTyZ/qx4KMjuMZF93Uyp0MTlu4kG25GowOdIsxpDPloAqDiV
 Y959N8ujX4wGE1IhpFXH2oJxS1vYYa750F70ACSvaLmZIGnnrwxKS5pU3Nzhr3CisNmchy
 IiMRNQMqmo3XJlMPiBlIgt36Zkijsr+8zOjYYX96lfj5Ci7gaq1IKebMpPjYyiD8gXCa6I
 eub4D/LpfQSU2KFTLE/EOncltISms7f2O424hRS9G0fDGiVl07q2UbmVZupZz7MBb+Nq3b
 StDWbKEik7iT/ANoumFeWSoChgmSDUoDmCwb9b+J8bS6WcrpVSuURdtt73DPPsIuZsf26z
 /7efJ+rao0rDx+/7IJ81gYmIFM4Q23e6PBFx0LdW++ugNQ92OGm7k3lFEFGzpFhJJ6QL4w
 pDw+fZT3OP8K+85ejSrVSAMj6nALyVrDy1NCiq9+FfFzdGybSjXZ1nWPjugl/8BVBmA9C/
 CRFM9BW1wIOjyQkCAdMRkYyL5iIsQFmT2TEC9J0yzwte1ytoLoBAX0HsxUUhPjAEmIPWcO
 e10NWD6031wKe8dPgoeG689O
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
Yoonsik Park=
