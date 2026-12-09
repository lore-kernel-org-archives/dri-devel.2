Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2896606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=XNCDB8L3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F31F010E7A1;
	Wed,  9 Dec 2026 12:17:00 +0000 (UTC)
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C23AC10E67F
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 12:16:51 +0000 (UTC)
Received: by mail-dl1-f42.google.com with SMTP id
 a92af1059eb24-1a2af4c8d00so1615200c88.0
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 04:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1796818611; x=1797423411; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XA+UL9OtDDKShqtSiYaKmUrujps3KzkimGfINkvQR/8=;
 b=XNCDB8L3JAr8HBNGggizluDD4iCaJIDPaet+wGMbgnl6p38dRecb8KIZj3Y5AZ6hSD
 U7vJPPFKZXkA47d1UeEqa8Mpd8SY7RKyBdv2T2EcC0u/Mhb3VZodxiGf9QG6fPNnUQU7
 6tRyEAlXdvfvlHvop5QZ6et1VWQNL3Ach0Ru0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796818611; x=1797423411;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XA+UL9OtDDKShqtSiYaKmUrujps3KzkimGfINkvQR/8=;
 b=e1ghGI2vE6ROnsULrC+AHXn9YEccKizIgK3wUzSRoBhdVLSsyW/OXPtRIrwXKnu64O
 bYtRZ/clxbKo5HfL4EdqWHX/+19fXNlCQ22BLFH7Dlr9MWWdDheZ69HuLFFFSkojdax2
 zwhgU5FrAYBp/qGyvHjZ06cHCmIgBFzfmBbby/Oo93QnWFEWi9zzPJYJuE6QQpgkaGro
 B2AsTwQggh4wzpBPoQYfHmq06XPxLqBpDvCK1QEwW/SNfLlByaowpAup5E0ImJpsP5pm
 ZrV2ppA7tAmol3AxZt7CVTlCIDqaqpVmIdmmc9eRTzUeG59LdEKDhL4fAJ8sewJP4bpG
 pouQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFxIECtb8wWR1WiHV26OiaBX4tIowEG+ELlPJWRfd1ZzFxiBenSDU/YxSjdGQFUnHgIOb3WX1KIngM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z//JSIS0l7KS5Ylm2s7aCyZ/RVNNlVXt2nCo+537wQteHpejxbQ
 f/F4RkrpOx/wKZEkUocmPYYI+3Z/8afLWMiV3YEyUpFKpwZ5GRHTHZGJ0cZQSnYyqYM=
X-Gm-Gg: AZFdTZcS21cicDEavP45Tsu6V43acx+4jlsuzi+F+ASf7VyGoKy95z0KvSrEZ+Q9pgi
 DLzeuFy456q/mi2B+bjVlComwXz4GMdrBI58Uznb98Zn9ig8mmYqQs8siv60KhzNXthJat6vzEs
 aai7x2rX2mWvYPc0b6kt+6oulEU60EJDo/OklHwm4fSoA6AaqBQv2NrpEc83/CHIrcdNI6oIJHh
 5COboJpLkMz5wIInkRoBpqortmITA6rYlWF7Bu7cOhO8oRyKqMNKoKLmsbnLUyMv/qu8SgTnQxF
 nqzZ+iWIo+GKFyI7QH9uRhUbqVPWruOFWRmeqCjKYSX5D1TeTu82hEF10t4Xmq5S5MHHMDSXeiF
 VXHRSuWT2FIjDNhptO1TxJ/0I5Bmk2gaULtbVj1Z7BFUdeJ+jmqygxlsz4W4fx/q+/oFXYrPMf5
 3ITYgxNmxxKAiYji2gI70gEaws/yN1+vyviFtdbSVLMTiFqqxqcHh+C/cA1snXT4ZC4kk+2mpAu
 EuzvairtELvYN/uwyl7YBJ9sYC78dKS4OiHolUVf8diCes3Ji89iBS9k3H1WiIsVJbrZx2Rp6OT
 f28c3IZr2wdo1Xgb4XF15M78wwrYy5aJKJHmdLriJBTchLWoWEH8yg1D+E7UO8xZVISEQlU/iDL
 6+ScoCejgLrf6zc3qQVNBIWGQLw42T9DKFg==
X-Received: by 2002:a05:701b:4343:b0:1b5:58d:fd9b with SMTP id
 a92af1059eb24-1b5fe86585bmr2255793c88.31.1796818610794; 
 Wed, 09 Dec 2026 04:16:50 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23cdbsm7527897eec.4.2026.12.09.04.16.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 04:16:50 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Igor Paunovic <royalnet026@gmail.com>, Midgy BALON <midgy971@gmail.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v4 3/7] accel/rocket: Stop the scheduler before releasing
 the IOMMU group
Date: Wed,  9 Dec 2026 21:16:18 +0900
Message-ID: <20261209121618.432800-3-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-rocket-fixes-v4-3-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
 <20261206-rocket-fixes-v4-3-75a6279bce98@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 07:17:14AM +0000, Arun Iyengar wrote:
> A job that times out in between runs
> rocket_reset(), which detaches a NULL group and drops a runtime PM
> reference of a disabled device.

Nit: iommu_detach_group() takes group->mutex, so this is a NULL pointer
dereference rather than a detach. The cover letter says so, the commit
message could too.

Reviewed-by: Sidong Yang <sidong.yang@furiosa.ai>

Thanks,
Sidong
