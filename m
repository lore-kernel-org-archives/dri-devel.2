Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC6F606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X8MWdfhz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF48F10E635;
	Thu, 17 Dec 2026 19:57:59 +0000 (UTC)
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com
 [74.125.231.138])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B49610F049
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 19:57:52 +0000 (UTC)
Received: by mail-oo2-f10.google.com with SMTP id
 46e09a7af769-8654beabcaaso400255a34.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 11:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797537472; x=1798142272; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1n4FTMExyvnfb0o3l679uGXg5+Rv7zs5mVpf48T+4E8=;
 b=X8MWdfhzvXr1xi8PzgaU1V/QnBb92suYXgomBzNcMTPs7XtYnGEyaEOArFSI+M9NIj
 DmUo4goq80bZKU6iN07L+oyEey5I+oqJKhF610bR5MKjEEh4z/HRpX841Cpn+1RigMTy
 DDmSElw7HDHD3oF6C215KTJ7GoMFYvvcigANBFNzBdvOVTlz045YOhSSSqACeM0MRrCJ
 VGQGbzA9kyvu4aEGD7Fl/G4NqgoIViyqE7GZwhkw+4tgCmVIcbGsagizbcAKHjgTQ7eD
 RgpojeOh1jliIxhpmQam1mR743Prr0sib/808sNdgwEas81QcJ7rKeeA46cskQ3bbo6V
 QISA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797537472; x=1798142272;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1n4FTMExyvnfb0o3l679uGXg5+Rv7zs5mVpf48T+4E8=;
 b=qP1/Lbd+t6L6uzFjU3UHPZzZ/KSrR+OQOgH4e0S/mfb+Kc/dLLAoTAXu5TUDEExTws
 7XCgNw/gyWTS5HoRglEpoXl9lQmiDFFsrCtSaS0F6ZC9h1c6r8SGX0UplpDPGcxuMeG/
 W2ixHNgcHpWBJJdNyLLVm52gumIqz0rABiHu0SC+oa2D27mKyz4GKF26dKLJ6IpQRwOx
 2ujxz7cB6xs03IHqLa2S13EXVwLp8mduxXJY+3rLJ1B9GYz//eomg7yshWOkX7Y6Yxnl
 a+KTzV6EezQew9Trf6LvDvplbvBDssRzqqPz/jFNcjDDhicySSar0LjkGk/Zpa3p0dIz
 goYw==
X-Forwarded-Encrypted: i=1;
 AL+hErHyq9rWvtXrVyt/7ICjZ+sj+r7Xi/cPP3POyMxcDvfenTYcEsFAm5MO3ICPqDBHs8m1BMVgkFjcq5k=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF9HjQrFv8NDnOPlT6WVPzB8SZQ2VGRb5VI81vdAo6Ru5N4yxrN
 GAGqTIq9Lt6i4OUT9+GmxC0OwiuhfU3ux1ABBdBk33QrpUp4ONaRBkh+
X-Gm-Gg: AZFdTZd9Yw8h88HDpsOUD9VcZR8T2f6V6BxIp1BANm8CUCx7euqL30zP6ooKUQnG/FI
 cfAfOrAFSYngHrhj1RacflMrXLOJvWn6rNekCh+AvURzJ1c1wO7Q3TQweQLSGgWwuOAnpMLMb8o
 Oh4IePxLS8ysXaGT7GQNsZvm6BdAlcRX4perWIJUmT4P1kOc1Oh0UuHVpmowOcrq8+C+B19z4RL
 uSw1UGJt5QANbqkIm42xUEuD9ij/dlv8PfWk31rBP080YnJGChj4Jf2SKD2NcBDNSv30dgJpkHy
 FoLDOmag0WyhdI4zbVzAWrojFSpt/jkF0ro2gR58Oo/lSQKcG4P7qMDL/sbxomzAgIzlDxDJOWm
 CdeB+zlnOqy8K/tKHcTB5bzUxbayC0glbFFjGTy04f/BMKog9n1hboy8ajM+fAgG/c5NAGOnf98
 LYz2tQ67h3/J4bvFLMw15Q1m/XHrqgjZfZ+yB7jPn31fglWgal0ADXd/HBS+5cbr6FJVzDa7lw4
 8Iw74W7xbgNYJIaVPJI2Y0hWZ/UKNRRKv+fRHI2trOnHCxtR5vRVhT6SWTnzZWZ5tRXqhQP10t4
 7sqoCLsGNhJVKuyzyYuLkhfzXo5pQIaEkdj7Vae3TQnALMf57FKS4L9JjFplz0tJhVE=
X-Received: by 2002:a05:6830:4127:b0:866:fc1:58ae with SMTP id
 46e09a7af769-866304aa5dfmr2407678a34.12.1797537472066; 
 Thu, 17 Dec 2026 11:57:52 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-865920d896esm9555012a34.1.2026.12.17.11.57.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 11:57:51 -0800 (PST)
Message-ID: <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
Date: Thu, 17 Dec 2026 13:57:49 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime
 resume
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Lukas Wunner <lukas@wunner.de>,
 Mika Westerberg <westeri@kernel.org>, Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org>
 <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
 <20261217180611.1137866-1-rathodpriyank@google.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261217180611.1137866-1-rathodpriyank@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Priyank, thanks for looking.

On 12/17/26 12:06 PM, Priyank Rathod wrote:
> Instead of scheduling data->work and downgrading the spurious-interrupt
> pci_info() globally, clearing PCI_EXP_RTSTA_PME synchronously in
> pcie_pme_runtime_resume() under data->lock (with spin_lock_irq) might
> be cleaner.
>
> pci_pm_default_resume() has already cleared the port's PMCSR.PME_Status
> and pci_pm_bridge_power_up_actions() has already resumed subordinate, so
> pcie_pme_handle_request() ends up walking an active bus for nothing and
> still shouldn't clear port->pme_poll when no IRQ fired. Clearing
> RTSTA_PME directly avoids the pcie_pme_suspend()/D3cold races, keeps
> pme_poll intact, and lets hardware raise any PME Pending event via a
> normal IRQ.
>
> Thanks,
> Priyank


That's a lot simpler, and after testing that approach it indeed works on 
my 16APH8 :) I will change v2 to use that approach.

I did have to clear it in a small bounded loop, because the pending PME 
doesn't raise an interrupt here. If Root Status is 00030009 on resume, 
clearing it once gives 00010009, the port's interrupt count doesn't 
change, and the port keeps waking up. Clearing it again fixes that.


One question though: pci_pm_bridge_power_up_actions() only runs when 
resuming from D3cold. From D3hot, could this lose a PME that the port 
reports on behalf of a conventional PCI device? If that matters, would 
you limit this to D3cold if it were you?

Best regards,

Ryan Brue

