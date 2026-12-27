Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F322606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tv9SbROj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0059C10EA6D;
	Sun, 27 Dec 2026 17:20:00 +0000 (UTC)
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A38910E83C
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 10:48:22 +0000 (UTC)
Received: by mail-dl1-f54.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so5315328c88.0
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 02:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798368502; x=1798973302; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pN5nVKkv/BYv3903nrS5cGJEY4K9aSGTfTs4qYYI2fM=;
 b=tv9SbROjvaGlJ60e0tGCRcRU4u1/fi2yued4L2LOIPKEsWklV/y8NI2qQXTMDF211A
 N90DR2OFNRkS5ys8gY/hsP1qRKNBnWvnQCQl/1wvKVV1iAMXZcTYc6XYFfCpXSCeuEIL
 nvrYqtHFw6qZdbYX6HFgA5AIksbVmXCfw6rgpxNnJoI5hg7ZZqIcTMGbV7w/mYty1qpC
 2ZM4/bIXyLkBv+P/b0YzzSxCHiottjWb8x1ge5K0dCAe8v22nGZkFdcYIxBsspkbZQ0X
 nIv6Ckj2fUSxEEZ+EE33jbHvEyTD/JNq+0lId+0Smu4DTWLTYYC56b4B7dCX8KsMmWRs
 gBgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798368502; x=1798973302;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pN5nVKkv/BYv3903nrS5cGJEY4K9aSGTfTs4qYYI2fM=;
 b=K8eZpuGeDjrAO1LhmcpUpWi/PiFeLcE5nmla/4qNkvPvfvL+TMRNTYw81WxOOOWcCf
 wLgZaIp479/VK93tHxPQdapiFdZqq9WkGr4aPhVQ9fMiL1rcBcqpDt6DHjTfMt5njg0k
 cPn/hy5lmcsrZ8k7YVzJ1m7xm8Nb4uB0ghLHEoz7lkJ23KA6mn4ntS3SpdhrsGOd58SC
 /v+35JwQDsLhg37hkHjLG/Mo3XwP32LVXNM60Tsr031exMadgcbPbg0iIAh8RfKWygh0
 EoMNY77XhKpqNKOioE33JMzNV+Ef4/PKpHc6ZoL+roDZAOf1O8xbTkDRVZ1KvV075rTn
 KT8w==
X-Forwarded-Encrypted: i=1;
 AL+hErF0tEXNmAE2MDMZ3ICgJWaodhRV4yx07BVfZFJPh3Fun4RiU2DLpF9C6XDXz09A22yjHlDbWjOsVKA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGNfGxK2ArPg552ocLJ5jabxpmZTkB2MgHHTRzgqCvhitsQgmYo
 NdYCX7+NM1E+CXdZ7xIY49OQ2H6JckH4S8P93I+IU4aHucFCX/oFK82o
X-Gm-Gg: AZFdTZd+JXJ8b8zD8QQfjmrJzWwqIHhYokTz8pEdHyFMQcXa7v+zYXrT5zLbWm/YvD+
 ni7gxtmoYcRJf6cHfpi6US+rT1djlkle2CAUOQ6BULtMC8P22OGXk5U36D5c5wHqHWrr61XAK/O
 9jXOxg2lcxBgFUa5f5+aQfU3Y1foMCx4c1AyOBt+qWNkKEZZDzNmf09zicFx5dRCjDVTkhB1bS4
 0G9nYph4PC23TrYlrf+ey8CmQP3XHufdRuXpT/tKaTqepHiVCImwiP2hpSPreYr5HAr/e8lHHkQ
 3V3TLSXTDfD38gRZargSSor1z8yVt1X2+yVC0oAinp9hiD9HHvqIDPML8Id/Gp6n9DL/P6QoCe7
 Dvet0xkvO7h/hDDh0+pXpkbFg9zCssP9JbzO5gEoCEZDZiswNKV2ARit53uyALYtLrR28EBf9Tb
 iPt0W7wHUd6J7wQwXtracnZSiN2W6VamMjQ5ijKSm+7I4zQZ8HpHmp1/D3mhMgWt2tdy9pPlbEe
 tMjQr1MB5gmYM92HKwLHwMnSO1xuU1avbKRLt4KjxX+8jINnhQ7zJmzPmSdEvQnwokzzSlDNweN
 yO5Kt/U9KAxBFit96MhS1H2SjCDr8VJ33zAmIwd7HKMmc9TsCWiPjLM8XQoPmt01ln26+9EnoTj
 JcXYSmnQIud0FRbO//Q+OaJ9Du8hbS5oDys60PMI+OVp5vVYxo0SCneZuVJ1/DBgn
X-Received: by 2002:a05:7300:4351:b0:386:a70b:75dc with SMTP id
 5a478bee46e88-38b1822e6d3mr27239461eec.11.1798368501255; 
 Sun, 27 Dec 2026 02:48:21 -0800 (PST)
Received: from gmail.com ([212.87.193.62]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d297552bdsm32115470eec.11.2026.12.27.02.48.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 02:48:20 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: Philipp Stanner <phasta@kernel.org>
Cc: Kunwu Chan <kunwu.chan@gmail.com>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Matthew Brost <matthew.brost@intel.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, "Paul E. McKenney" <paulmck@kernel.org>,
 Frederic Weisbecker <frederic@kernel.org>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
 Joel Fernandes <joelagnelf@nvidia.com>,
 Josh Triplett <josh@joshtriplett.org>, Uladzislau Rezki <urezki@gmail.com>,
 Steven Rostedt <rostedt@goodmis.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>,
 Lyude Paul <lyude@redhat.com>,
 "Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 rust-for-linux@vger.kernel.org, linux-media@vger.kernel.org,
 dri-devel@lists.freedesktop.org, rcu@vger.kernel.org
Subject: Re: [PATCH v4 1/9] rust: rcu: Add RcuState
Date: Sun, 27 Dec 2026 18:47:57 +0800
Message-ID: <20261227104805.3325220-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222101534.620641-3-phasta@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 11:15:27 +0100 Philipp Stanner <phasta@kernel.org> wrote:

> Currently, Rust's RCU abstractions only provide a full
> synchronize_rcu(). Many users, however, only want to wait for one grace
> period if a specific grace period has not already passed.
> 
> Add RcuState, an object identifying a grace period, and implement a
> method to conditionally synchronize for that grace period.
> 
> Signed-off-by: Philipp Stanner <phasta@kernel.org>
> Suggested-by: Gary Guo <gary@garyguo.net>
> Acked-by: Gary Guo <gary@garyguo.net>
> ---
>  rust/helpers/rcu.c      |  5 +++++
>  rust/kernel/sync/rcu.rs | 37 +++++++++++++++++++++++++++++++++++++
>  2 files changed, 42 insertions(+)
> 
> diff --git a/rust/helpers/rcu.c b/rust/helpers/rcu.c
> index 481274c05857..570ee76b7247 100644
> --- a/rust/helpers/rcu.c
> +++ b/rust/helpers/rcu.c
> @@ -11,3 +11,8 @@ __rust_helper void rust_helper_rcu_read_unlock(void)
>  {
>  	rcu_read_unlock();
>  }
> +
> +__rust_helper void rust_helper_cond_synchronize_rcu(unsigned long cookie)
> +{
> +	cond_synchronize_rcu(cookie);
> +}
> diff --git a/rust/kernel/sync/rcu.rs b/rust/kernel/sync/rcu.rs
> index 0daa1ac87d81..ca1bd6e1d6db 100644
> --- a/rust/kernel/sync/rcu.rs
> +++ b/rust/kernel/sync/rcu.rs
> @@ -86,3 +86,40 @@ pub fn synchronize_rcu() {
>      // SAFETY: `synchronize_rcu()` is always safe to be called from process context.
>      unsafe { bindings::synchronize_rcu() };
>  }
> +
> +/// An RCU grace period snapshot.
> +///
> +/// Useful for waiting for said grace period if necessary. If you just drop this
> +/// object, nothing happens.
> +#[derive(Copy, Clone)]
> +pub struct RcuState(usize);
> +
> +impl RcuState {
> +    /// Create a new RcuState. It stores an identifier of the current grace
> +    /// period so that you can later wait on it.


A reader could start after the current GP started but before
new().  That GP needn't wait for this reader, but
cond_synchronize() has to.

I like Gary's wording from v2 [1] here.

    /// Snapshot current RCU state.

I'd also drop "said grace period" from the comment above
RcuState.

Thanks,
Kunwu

[1] https://lore.kernel.org/all/DN4G16NA0JJF.QCQBZ2S4U1GZ@garyguo.net/


> +    #[inline]
> +    pub fn new() -> Self {
> +        // SAFETY: `get_state_synchronize_rcu()` is always safe to be called.
> +        let cookie: usize = unsafe { bindings::get_state_synchronize_rcu() };
> +
> +        Self(cookie)
> +    }
> +
> +    /// Make sure that a full RCU grace period has passed since this RcuState
> +    /// was created.
> +    ///
> +    /// Executes a [`synchronize_rcu()`] if that's not the case. Thus, you must
> +    /// not call this in atomic context.
> +    #[inline]

> +        // SAFETY: This is the right cookie. The function runs in process context.
> +        unsafe { bindings::cond_synchronize_rcu(self.0) };
> +    }
> +}
> +
> +impl Default for RcuState {
> +    #[inline]
> +    fn default() -> Self {
> +        Self::new()
> +    }
> +}
> -- 
> 2.56.0
> 
> 

