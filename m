Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53905606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=f9cldh1M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B18B2112670;
	Thu,  3 Dec 2026 10:26:21 +0000 (UTC)
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4A8411266A
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:26:14 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jg9l72fQbz8tx7;
 Thu, 03 Dec 2026 11:26:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1796293571; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=M/4O09+KSgRA1yWqpMfrwKvVP1wT7+t+Pd9+LFXJgH0=;
 b=f9cldh1Mzl6VgO/Ba2rJBV2zPH8YSp6+5cZRPWZZhNai2n+NjIHr/eOwpXXH9gBmkXdiXP
 hGiBUe7U+hstNOxSOhbU4TD5CZVo1O9OmMyLTax3GuAKzRHOOygWpjd8xuUzA/KHkxFJD4
 ZBOPDVrd2NsbBx8JnfWrI0ygtLFA7B5mxKRWORVHlYCve5xardgyzrTYmS9zpdP4+q+tCv
 o9Nz+rr2wiclioRN/3CvF9n1N0lE4hsEWnrLal4ADBiMtWg+jeC9Lv/Pt6bWSjtrdLuiKo
 t+ldNOXTY0VyCa/1/dJ4Kx9w7ryt0GXlKqU8uUjrD9jU+7O9GZkn0WpgksgjfQ==
Message-ID: <0475e49c9ef2c122f784f2fd449eb48e731ba1ee.camel@mailbox.org>
Subject: Re: [PATCH v3 1/9] rust: rcu: Add RcuState
From: Philipp Stanner <phasta@mailbox.org>
To: Gary Guo <gary@garyguo.net>, Philipp Stanner <phasta@kernel.org>, Miguel
 Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 =?ISO-8859-1?Q?Bj=F6rn?= Roy Baron	 <bjorn3_gh@protonmail.com>, Benno
 Lossin <lossin@kernel.org>, Andreas Hindborg	 <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross	 <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>, Daniel Almeida	
 <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, Onur =?ISO-8859-1?Q?=D6zkan?=
 <work@onurozkan.dev>, Sumit Semwal	 <sumit.semwal@linaro.org>, Christian
 =?ISO-8859-1?Q?K=F6nig?=	 <christian.koenig@amd.com>, Matthew Brost
 <matthew.brost@intel.com>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, "Paul E. McKenney"	 <paulmck@kernel.org>, Frederic
 Weisbecker <frederic@kernel.org>, Neeraj Upadhyay
 <neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Josh
 Triplett	 <josh@joshtriplett.org>, Uladzislau Rezki <urezki@gmail.com>,
 Steven Rostedt	 <rostedt@goodmis.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>,  Lai Jiangshan <jiangshanlai@gmail.com>,
 Zqiang <qiang.zhang@linux.dev>, Lyude Paul <lyude@redhat.com>, "Joel
 Fernandes (NVIDIA)" <joel@joelfernandes.org>, Boris Brezillon
 <boris.brezillon@collabora.com>, Yuvan Shen	 <yuvi.shen@outlook.com>
Cc: rust-for-linux@vger.kernel.org, linux-media@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, rcu@vger.kernel.org
Date: Thu, 03 Dec 2026 11:26:07 +0100
In-Reply-To: <DNAETMXKVD6W.235BUDGLHC8QH@garyguo.net>
References: <20261202113914.1660411-2-phasta@kernel.org>
 <20261202113914.1660411-3-phasta@kernel.org>
 <DNAETMXKVD6W.235BUDGLHC8QH@garyguo.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-ID: 8a84d19cb304a0d38a5
X-MBO-RS-META: a1a8enoi6qi9perq9srfetcrsctxmeyy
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
Reply-To: phasta@kernel.org
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-02 at 17:06 +0000, Gary Guo wrote:
> On Wed Dec 2, 2026 at 11:39 AM GMT, Philipp Stanner wrote:
> > Currently, Rust's RCU abstractions only provide a full
> > synchronize_rcu(). Many users, however, only want to wait for one grace
> > period if a specific grace period has not already passed.
> >=20
> > Add RcuState, an object identifying a grace period, and implement a
> > method to conditionally synchronize for that grace period.
> >=20
> > Signed-off-by: Philipp Stanner <phasta@kernel.org>
> > Suggested-by: Gary Guo <gary@garyguo.net>
>=20
> Please ensure `#[inline]` is added as Sashiko points out.
>=20
> Acked-by: Gary Guo <gary@garyguo.net>

Thx for the Ack

in this case inline is kind of non-controversial, but I still don't get
what the inline-rules are for Rust.

Sashiko-bro for example also wants this to be inline, which does not
seem reasonable to me for status():


    unsafe fn __status(&self) -> Result {
        // SAFETY: Safe by the function's safety requirements.
        let res =3D unsafe { (*self.as_raw()).error };

        to_result(res)
    }

    /// Query a fence's status at the moment of the function call.
    ///
    /// If it is signaled, return the fence's result, i.e., determine if it=
 was
    /// signaled with an error.
    pub fn status(&self) -> Poll<Result> {
        // SAFETY: `self` is valid.
        if unsafe { bindings::dma_fence_is_signaled(self.as_raw()) } {
            // SAFETY: The fence is signaled. The C backend ensures orderin=
g.
            let status =3D unsafe { self.__status() };

            return Poll::Ready(status);
        }

        Poll::Pending
    }

In C we spent years explaining to people that the compiler should
decide what to inline, with only some exceptions. Yet for Rust we shall
decide ourselves. Why?
